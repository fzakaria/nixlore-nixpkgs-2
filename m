From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labctl: init at 0.0.15
Date: Mon, 29 May 2023 04:11:35 +0000
Message-ID: <234679.rc1208855266@nixpkgs.nixlore.dev>
In-Reply-To: <234679.rc1208764782@nixpkgs.nixlore.dev>
References: <234679@nixpkgs.nixlore.dev> <234679.rc1208764782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234679#discussion_r1208855266
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/labctl/default.nix b/pkgs/tools/networking/labctl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "-X=github.com/labctl/labctl/app.date=1970-01-01T00:00:00Z"
> +  ];
> +
> +  postInstall = ''
> +    local INSTALL="$out/bin/labctl"
> +    installShellCompletion --cmd labctl \
> +      --bash <(echo "complete -C $INSTALL labctl") \
> +      --zsh <(echo "complete -o nospace -C $INSTALL labctl")

![image](https://github.com/NixOS/nixpkgs/assets/80165193/5632f819-7524-4133-ba68-f037db3dee61)
![image](https://github.com/NixOS/nixpkgs/assets/80165193/35e27af3-557c-4403-9e81-43654b9586c6)

It seems to work fine. 
ZSH seems to have a function for complete:
```
which complete
complete () {
	emulate -L zsh
	local args void cmd print remove
	args=("$@") 
	zparseopts -D -a void o: A: G: W: C: F: P: S: X: a b c d e f g j k u v p=print r=remove
	if [[ -n $print ]]
	then
		printf 'complete %2$s %1$s\n' "${(@kv)_comps[(R)_bash*]#* }"
	elif [[ -n $remove ]]
	then
		for cmd
		do
			unset "_comps[$cmd]"
		done
	else
		compdef _bash_complete\ ${(j. .)${(q)args[1,-1-$#]}} "$@"
	fi
}
```

I used the same thing the [waypoint](https://github.com/NixOS/nixpkgs/blob/e10802309bf9ae351eb27002c85cfdeb1be3b262/pkgs/applications/networking/cluster/waypoint/default.nix#L27-L52) derivation is implementing. 

Okay just installed waypoint and opend a new shell 
![image](https://github.com/NixOS/nixpkgs/assets/80165193/f016f244-87f5-4128-893b-b887e1cef831)
zsh seems broken their because it dosn't exececute the command, executing the content of the file in ${waypoint}/share/zsh/site-functions/_labctl works fine and makes completion work.
Bash works fine 
![image](https://github.com/NixOS/nixpkgs/assets/80165193/4cd350bb-0bb2-49a7-a370-6e8b8300b3a2)
