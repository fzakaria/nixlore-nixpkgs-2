From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: Allow any or no protocol
Date: Thu, 19 Aug 2021 17:21:15 +0000
Message-ID: <134782.rc692337083@nixpkgs.nixlore.dev>
In-Reply-To: <134782.rc692183581@nixpkgs.nixlore.dev>
References: <134782@nixpkgs.nixlore.dev> <134782.rc692183581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134782#discussion_r692337083
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -467,10 +467,6 @@ in
>      ];
>  
>      assertions = [
> -      {

Originally I wanted something like this in our common server role:
```nix
{
  config = {
    services.dovecot2.enableImap = lib.mkForce false;
    services.dovecot2.enablePop3 = lib.mkForce false;

    # I consider this to be a poor default!
    services.dovecot2.enablePAM = lib.mkForce false;
  };
}
```

And then consistently just use `services.dovecot2.protocols`. It feels more natural to me.
