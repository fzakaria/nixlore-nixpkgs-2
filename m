From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos-generate-config: don't show binary name multiple times
Date: Tue, 23 Jun 2020 12:18:19 +0000
Message-ID: <91353.patch.5de9191b49f0@nixpkgs.nixlore.dev>
In-Reply-To: <91353@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353/commits/5de9191b49f0ffa91425d4bebc9fda6abdd33ea8
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because we print the binary name and the relevant error when e.g.
`show_help()` or `parse_options()` errors out, we don't need to add the
binary name to the error message until we're ready to print it.
---
 .../installer/tools/nixos-generate-config/src/lib.rs  | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config/src/lib.rs b/nixos/modules/installer/tools/nixos-generate-config/src/lib.rs
index d7e854a69bc4..12cbf03f18b7 100644
--- a/nixos/modules/installer/tools/nixos-generate-config/src/lib.rs
+++ b/nixos/modules/installer/tools/nixos-generate-config/src/lib.rs
@@ -82,20 +82,19 @@ fn parse_options(args: &[String]) -> Result<Options> {
     }
 }
 
-fn show_help(app_name: &str) -> Result<()> {
+fn show_help() -> Result<()> {
     let status = try_with!(
         Command::new(MAN_EXECUTABLE)
             .arg("nixos-generate-config")
             .env("MANPATH", NIXOS_MANPAGES)
             .status(),
-        "{}: failed to open man page",
-        app_name
+        "failed to open man page"
     );
 
     match status.code() {
         Some(0) => Ok(()),
-        Some(code) => bail!("{}: man exited with {}", app_name, code),
-        None => bail!("{}: man was killed by signal", app_name),
+        Some(code) => bail!("man exited with {}", code),
+        None => bail!("man was killed by signal"),
     }
 }
 
@@ -113,7 +112,7 @@ pub fn run_app(args: &[String]) -> i32 {
     };
 
     if opts.show_help {
-        if let Err(err) = show_help(app_name) {
+        if let Err(err) = show_help() {
             writeln!(io::stderr(), "{}: {}", app_name, err)
                 .expect("Failed to write error to stderr");
 
