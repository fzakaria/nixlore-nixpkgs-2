From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks: patch out hardcoded path
Date: Sun, 17 Jan 2021 09:14:38 +0000
Message-ID: <109608.rc559103873@nixpkgs.nixlore.dev>
In-Reply-To: <109608.rc559100981@nixpkgs.nixlore.dev>
References: <109608@nixpkgs.nixlore.dev> <109608.rc559100981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109608#discussion_r559103873
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gomuks/hardcoded_path.patch b/pkgs/applications/networking/instant-messengers/gomuks/hardcoded_path.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/lib/notification/notify_linux.go
> ++++ b/lib/notification/notify_linux.go
> +@@ -32,7 +32,7 @@ func Send(title, text string, critical, sound bool) error {
> + 		if critical {
> + 			soundName = "complete"
> + 		}
> +-		exec.Command("paplay", "/usr/share/sounds/freedesktop/stereo/"+soundName+".oga").Run()
> ++		exec.Command("paplay", "/run/current-system/sw/share/sounds/freedesktop/stereo/"+soundName+".oga").Run()

Yep, you add a string to the replaced to the patch, and substitute a value from the patch phase.

```
  patches = [
    (substituteAll {
      src = ./yourpatchgoeshere.patch;
      replaceme = "${pkgs.sound-theme-freedesktop}/path/to/your/files";
    })
  ];
```
