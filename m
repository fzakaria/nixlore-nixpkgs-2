From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darling: init at unstable-2023-05-02
Date: Sun, 23 Apr 2023 17:46:21 +0000
Message-ID: <227765.rc1174618769@nixpkgs.nixlore.dev>
In-Reply-To: <227765.patch.29bca808c170@nixpkgs.nixlore.dev>
References: <227765@nixpkgs.nixlore.dev> <227765.patch.29bca808c170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227765#discussion_r1174618769
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/darling/default.nix b/pkgs/applications/emulators/darling/default.nix
> @@ -0,0 +1,172 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    chmod +x src/external/bootstrap_cmds/migcom.tproj/mig.sh
> +    patchShebangs .
> +
> +    sed -i 's|SETUID||g' src/startup/CMakeLists.txt
> +    sed -i 's|SETGID||g' src/external/basic_cmds/CMakeLists.txt

```suggestion
    substituteInPlace src/startup/CMakeLists.txt --replace SETUID ""
    substituteInPlace src/external/basic_cmds/CMakeLists.txt --replace SETGID ""
```

`substituteInPlace` warns when the pattern is not found.
