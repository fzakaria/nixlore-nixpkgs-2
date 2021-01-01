From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: init at unstable-2020-12-14
Date: Fri, 01 Jan 2021 21:53:33 +0000
Message-ID: <108164.rc550811126@nixpkgs.nixlore.dev>
In-Reply-To: <108164.rc550809697@nixpkgs.nixlore.dev>
References: <108164@nixpkgs.nixlore.dev> <108164.rc550809697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108164#discussion_r550811126
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/solanum/default.nix b/pkgs/servers/irc/solanum/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "solanum-ircd";
> +    repo = pname;
> +    rev = "551e5a146eab4948ce4a57d87a7f671f2d7cc02d";
> +    sha256 = "14cd2cb04w6nwck7q49jw5zvifkzhkmblwhjfskc2nxcdb5x3l96";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace include/defaults.h --replace 'PKGLOCALSTATEDIR "' '"/var/lib/solanum'

Well then we should properly patch all the other occurences of $out as well:

```
52:#define ETC_DIR "/nix/store/jjah3pw7p6r5facbkqq6iqqhj9z2zpxj-solanum-unstable-2020-12-14/etc"
258:#define HELP_DIR "/nix/store/jjah3pw7p6r5facbkqq6iqqhj9z2zpxj-solanum-unstable-2020-12-14/help"
261:#define IRCD_PREFIX "/nix/store/jjah3pw7p6r5facbkqq6iqqhj9z2zpxj-solanum-unstable-2020-12-14"
270:#define LOG_DIR "/nix/store/jjah3pw7p6r5facbkqq6iqqhj9z2zpxj-solanum-unstable-2020-12-14/logs"
307:#define MODULE_DIR "/nix/store/jjah3pw7p6r5facbkqq6iqqhj9z2zpxj-solanum-unstable-2020-12-14/modules"
355:#define PKGLIBEXECDIR "/nix/store/jjah3pw7p6r5facbkqq6iqqhj9z2zpxj-solanum-unstable-2020-12-14/bin"
358:#define PKGLOCALSTATEDIR "/nix/store/jjah3pw7p6r5facbkqq6iqqhj9z2zpxj-solanum-unstable-2020-12-14/etc"
361:#define PKGRUNDIR "/nix/store/jjah3pw7p6r5facbkqq6iqqhj9z2zpxj-solanum-unstable-2020-12-14/etc"
```

At least LOG_DIR and  PKGRUNDIR look like addtional candidates for patching.
