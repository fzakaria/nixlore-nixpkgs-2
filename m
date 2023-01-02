From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.trivial: add earliestReleaseIsoDate and earliestReleaseIsoDateTime
Date: Mon, 02 Jan 2023 23:35:58 +0000
Message-ID: <208827.c1369271918@nixpkgs.nixlore.dev>
In-Reply-To: <208827@nixpkgs.nixlore.dev>
References: <208827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208827#issuecomment-1369271918
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example of use, in the Mattermost package:

```diff
diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
index 01819e8e99f..62e379f7d7d 100644
--- a/pkgs/servers/mattermost/default.nix
+++ b/pkgs/servers/mattermost/default.nix
@@ -30,7 +30,7 @@ buildGoModule rec {
     "-w"
     "-X github.com/mattermost/mattermost-server/v6/model.Version=${version}"
     "-X github.com/mattermost/mattermost-server/v6/model.BuildNumber=${version}-nixpkgs"
-    "-X github.com/mattermost/mattermost-server/v6/model.BuildDate=1970-01-01"
+    "-X github.com/mattermost/mattermost-server/v6/model.BuildDate=${lib.earliestReleaseIsoDate}"
     "-X github.com/mattermost/mattermost-server/v6/model.BuildHash=v${version}"
     "-X github.com/mattermost/mattermost-server/v6/model.BuildHashEnterprise=v${version}"
     "-X github.com/mattermost/mattermost-server/v6/model.BuildEnterpriseReady=false"
```

```bash
$ ./result/bin/mattermost version
Version: 7.5.2
Build Number: 7.5.2-nixpkgs
Build Date: 2023-05-01
Build Hash: v7.5.2
Build Enterprise Ready: false
```
