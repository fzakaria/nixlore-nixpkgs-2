From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Fri, 31 Mar 2023 17:41:10 +0000
Message-ID: <223932.c1492354098@nixpkgs.nixlore.dev>
In-Reply-To: <223932@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#issuecomment-1492354098
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, one thing that concerned me was that neither solution would recreate user home directories if they were deleted and then a system config was activated. So I added this to test it out, expecting for it to fail with this PR but succeed without it:

```diff
diff --git a/nixos/tests/mutable-users.nix b/nixos/tests/mutable-users.nix
index ebe32e6487e..d9025295934 100644
--- a/nixos/tests/mutable-users.nix
+++ b/nixos/tests/mutable-users.nix
@@ -69,5 +69,9 @@ import ./make-test-python.nix ({ pkgs, ...} : {
         for file in files_to_check:
             assert machine.succeed(f"sha256sum {file}") == expected_hashes[file]
             assert machine.succeed(f"stat {file}") == expected_stats[file]
+
+    with subtest("activate does change things"):
+        machine.succeed("/run/current-system/bin/switch-to-configuration test")
+        machine.succeed('test -e /home/dry-test') # home WAS recreated
   '';
 })
```

Above this diff, the test removes the home directory so that it can make sure `dry-activate` doesn't recreate it. To my surprise, it succeed even with this PR. Turns out [`switch-to-configuration` has logic for tmpfiles](https://github.com/jsoo1/nixpkgs/blob/ef2774304085ecd29984ca888caf83dd5032344a/nixos/modules/system/activation/switch-to-configuration.pl#L849-L851) which automatically covers it with the tmpfiles solution. I think we'd have to add a bunch of logic if we wanted to do this with oneshots.

Between that, the fact that creating a oneshot per user seems excessive, and the fact that this problem has *always* existed for users of remote-fs homes, I think the tmpfiles solution is probably the right way to go.

I would also recommend adding that diff to this PR. Once that's done I'll ask ofborg to tests `mutableUsers` and `user-home-mode`, and we'll be looking pretty good.
