From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wofi-emoji: 2021-05-24 -> 2022-08-19
Date: Fri, 19 Aug 2022 20:43:37 +0000
Message-ID: <187494.rc950546278@nixpkgs.nixlore.dev>
In-Reply-To: <187494.patch.8fc1fc46c601@nixpkgs.nixlore.dev>
References: <187494@nixpkgs.nixlore.dev> <187494.patch.8fc1fc46c601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187494#discussion_r950546278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wofi-emoji/default.nix b/pkgs/applications/misc/wofi-emoji/default.nix
> @@ -1,30 +1,27 @@
> [...]
> +  buildInputs = [ wofi wtype wl-clipboard ];
>    nativeBuildInputs = [ jq ];
>  
>    postPatch = ''
> -    cp "${emojiJSON}/db/emoji.json" .
>      substituteInPlace build.sh \
> -      --replace 'curl https://raw.githubusercontent.com/github/gemoji/master/db/emoji.json' 'cat emoji.json'
> +      --replace 'curl https://raw.githubusercontent.com/muan/emojilib/v3.0.6/dist/emoji-en-US.json' 'cat emoji-en-US.json'

```suggestion
      --replace 'curl ${emojiJSON.url}' 'cat emoji-en-US.json'
```
