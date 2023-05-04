From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Package rpmtools
Date: Thu, 04 May 2023 23:57:21 +0000
Message-ID: <227334.rc1185609634@nixpkgs.nixlore.dev>
In-Reply-To: <227334.patch.77011cc86687@nixpkgs.nixlore.dev>
References: <227334@nixpkgs.nixlore.dev> <227334.patch.77011cc86687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227334#discussion_r1185609634
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/lint.nix b/pkgs/tools/package-management/rpm/lint.nix
> @@ -0,0 +1,87 @@
> [...]
> +    homepage = "https://github.com/rpm-software-management/rpmlint";
> +    downloadPage = "https://github.com/rpm-software-management/rpmlint/releases";
> +    changelog = "https://github.com/rpm-software-management/rpmlint/releases/tag/${version}";
> +    license = licenses.gpl2Only;
> +    maintainers = [];
> +    mainProgram = "rpmlint"; # Most tutorials only explain this tools but it is used one time
> +    platforms = platforms.unix;
> +    sourceProvenance = with sourceTypes; [ fromSource ];

Weird it is not `soureProvenances`:

```

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/stdenv/generic/check-meta.nix:91:17:

           90|
           91|   isNonSource = sourceTypes: lib.lists.any (t: !t.isSource) sourceTypes;
             |                 ^
           92|
```

https://gist.github.com/GrahamcOfBorg/1da26d3f25f5e7af18815170d5e04ba2 it was not catched by nixpgs-review
