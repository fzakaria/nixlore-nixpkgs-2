From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: remove systemd option incompatible with nodejs
Date: Mon, 27 Sep 2021 16:33:18 +0000
Message-ID: <139632.rc716859897@nixpkgs.nixlore.dev>
In-Reply-To: <139632.patch.024cd34b16fd@nixpkgs.nixlore.dev>
References: <139632@nixpkgs.nixlore.dev> <139632.patch.024cd34b16fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139632#discussion_r716859897
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -66,7 +66,6 @@ in
>          RestrictNamespaces = "yes";
>          RestrictRealtime = "yes";
>          RestrictSUIDSGID = "yes";

```suggestion
        RestrictSUIDSGID = "yes";
        MemoryDenyWriteExecute = "no"; # v8 JIT requires memory segments to be Writable-Executable.
```

Absence of the entry is not the same as the entry being explicitly set to no, along with a comment.
