From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechatScripts.weechat-grep: init at 0.8.5
Date: Thu, 14 Jul 2022 18:05:59 +0000
Message-ID: <181448.rc921438310@nixpkgs.nixlore.dev>
In-Reply-To: <181448.patch.e5e213afb892@nixpkgs.nixlore.dev>
References: <181448@nixpkgs.nixlore.dev> <181448.patch.e5e213afb892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181448#discussion_r921438310
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  passthru = {
> +    scripts = [ "grep.py" ];
> +  };
> +
> +  meta = with lib; {
> +    description = "Search in Weechat buffers and logs (for Weechat 0.3.*)";
> +    homepage = "https://github.com/weechat/scripts/blob/master/python/grep.py";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
`gpl3` is deprecated and should be replaced with either `gpl3Only`, `gpl3Plus` or `gpl3ClasspathPlus`. In this case `gpl3Plus` seem to be the [right one](https://github.com/weechat/scripts/blob/27f8930938be42a6b80408a6c2b80df759faebb3/python/grep.py#L7-L8).
