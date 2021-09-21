From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Tue, 21 Sep 2021 18:14:40 +0000
Message-ID: <135778.rc713299305@nixpkgs.nixlore.dev>
In-Reply-To: <135778.patch.07d3df31b838@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.patch.07d3df31b838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r713299305
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/patches/disable-dynamic-schema-fetching.patch b/pkgs/development/web/rover/patches/disable-dynamic-schema-fetching.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/crates/rover-client/build.rs
> ++++ b/crates/rover-client/build.rs
> +@@ -25,7 +25,7 @@ fn main() -> std::io::Result<()> {
> +     let client = Client::new();
> +     let etag_path = PathBuf::from(".schema/etag.id");
> +
> +-    let should_update_schema = !(etag_path.exists()) || online::sync::check(None).is_ok();
> ++    let should_update_schema = false;

Not blocking, but we should probably upstream a fix for this in the form of an env var
