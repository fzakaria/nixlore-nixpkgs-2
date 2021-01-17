From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks: patch out hardcoded path
Date: Sun, 17 Jan 2021 13:04:38 +0000
Message-ID: <109608.rc559178738@nixpkgs.nixlore.dev>
In-Reply-To: <109608.rc559162798@nixpkgs.nixlore.dev>
References: <109608@nixpkgs.nixlore.dev> <109608.rc559162798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109608#discussion_r559178738
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gomuks/hardcoded_path.patch b/pkgs/applications/networking/instant-messengers/gomuks/hardcoded_path.patch
> @@ -0,0 +1,14 @@
> [...]
> + 		if critical {
> + 			soundName = "complete"
> + 		}
> +-		exec.Command("paplay", "/usr/share/sounds/freedesktop/stereo/"+soundName+".oga").Run()
> ++		exec.Command("@pulseaudio@/bin/paplay", "@soundTheme@/share/sounds/freedesktop/stereo/"+soundName+".oga").Run()
> + 	}
> +-	return exec.Command("notify-send", args...).Run()
> ++	return exec.Command("@libnotify@/bin/notify-send", args...).Run()

I expanded the comment near the patch to note this.
