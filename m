From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: Request credentials only for selected pools
Date: Sat, 18 Jul 2020 08:34:32 +0000
Message-ID: <93395.rc456766366@nixpkgs.nixlore.dev>
In-Reply-To: <93395.patch.fc4ea9ecbad9@nixpkgs.nixlore.dev>
References: <93395@nixpkgs.nixlore.dev> <93395.patch.fc4ea9ecbad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93395#discussion_r456766366
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -191,13 +191,14 @@ in
> [...]
> -          Request encryption keys or passwords for all encrypted datasets on import.
> -          For root pools the encryption key can be supplied via both an
> -          interactive prompt (keylocation=prompt) and from a file
> -          (keylocation=file://).
> +          Request encryption keys or passwords for all or only a specified set
> +          of encrypted datasets on import. For root pools the encryption key
> +          can be supplied via both an interactive prompt (keylocation=prompt)
> +          and from a file (keylocation=file://).

```suggestion
          If true on import encryption keys or passwords for all of encrypted datasets
          are requested. To only decrypt selected datasets supply a list of dataset 
          names instead. For root pools the encryption key can be supplied via both 
          an interactive prompt (keylocation=prompt) and from a file (keylocation=file://).
```
