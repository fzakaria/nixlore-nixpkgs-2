From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 14:34:57 +0000
Message-ID: <109393.rc563159561@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc563157379@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc563157379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563159561
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,71 @@
> [...]
> +      src = ./bee-clef.patch;
> +      clef = "${go-ethereum}/bin/clef";
> +      inherit outputDir;
> +
> +      # this fails, but i also need to somehow inject paths that are referring to files in $out 
> +      #??? inherit out;
> +    })
> +  ];

the reason i was advised to use a patch file is to fail loudly when the upstream changes.

also note that the upstream files do not contain clear markers for replacements, so a `substituteInPlace` would be much more fragile. the patch file is there basically to add those markers in a failsafe way.

initially i used `sed`, which is practically a `substituteAll`, when i was advised to add a patch file.

the rest i'll do now, thank you!
