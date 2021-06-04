From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clifm: init at 1.1
Date: Fri, 04 Jun 2021 07:57:20 +0000
Message-ID: <125052.rc645370159@nixpkgs.nixlore.dev>
In-Reply-To: <125052.patch.1245d3b6a7ea@nixpkgs.nixlore.dev>
References: <125052@nixpkgs.nixlore.dev> <125052.patch.1245d3b6a7ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125052#discussion_r645370159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clifm/default.nix b/pkgs/applications/misc/clifm/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +assert withIconSupport -> icons-in-terminal != null;
> +
> +let
> +  wrapBins = optionals withRemoteSupport [ sshfs curlftpfs cifs-utils ]
> +          ++ optionals withCompressionSupport [ atool archivemount cdrkit p7zip
> +                                                cdrtools ]
> +          ++ optional withIconSupport icons-in-terminal
> +          ++ extraDeps;

```suggestion
  wrapBins = lib.optionals withRemoteSupport [ sshfs curlftpfs cifs-utils ]
    ++ lib.optionals withCompressionSupport [ atool archivemount cdrkit p7zip cdrtools ]
    ++ lib.optional withIconSupport icons-in-terminal
    ++ extraDeps;
```
