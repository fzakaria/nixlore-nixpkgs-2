From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Thu, 28 Jan 2021 12:00:47 +0000
Message-ID: <110822.rc566039001@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564596556@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r566039001
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,113 @@
> [...]
> +        LockPersonality = "true";
> +        RestrictRealtime = "true";
> +        RestrictSUIDSGID= "true";
> +        RemoveIPC = "true";
> +        SystemCallFilter = "~@clock @debug @module @mount @raw-io @reboot @swap @privileged @resources @cpu-emulation @obsolete"; # maybe whitelist
> +        SystemCallArchitectures = "native";
> +        MemoryDenyWriteExecute = "true";
> +	      DynamicUser = true;

The probably formally more correct but likely not practical approach would be to generate all the keys etc. manually and reference them in the config file. (example takes parts from https://gist.github.com/mohe2015/9ac9529db54c3f2123cf06e5d424887d) So:
```nix
[
  {
    name = "acme";
    type = "ACME";
   # seems to have no data associated with it?
  }
  {
    name = "jwk";
    type = "JWK";
    key = /run/keys/some-jwk-key; # needs to be valid json? probably shouldn't be put into the nix store unencrypted?
    encryptedKey = /run/keys/the-jwk-key-encrypted; # needs to be valid json?
    # see https://github.com/smallstep/certificates/discussions/427 for a description of how this works
    claims = {
      enableSSHCA = true;
    };
  }
  {
    name = "Google";
    type = "OIDC";
    clientID = "";
    clientSecret = ""; # probably shouldn't be put into the nix store unencrypted.
    # We probably would need to encrypt the configuration at build and decrypt it before calling the executable to prevent leaking in the nix store.
    configurationEndpoint = "";
  }
]
```
If all referenced files need to be json then the generation itself could probably be automated. The problem is that we should probably provide instruction on how to generate the keys then or reference step-cli commands  for that.
