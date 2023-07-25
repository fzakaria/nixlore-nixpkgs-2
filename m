From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hugo on darwin can't download modules with openssl error, STORE routines::unregistered scheme
Date: Tue, 25 Jul 2023 16:46:39 +0000
Message-ID: <245185.c1650186759@nixpkgs.nixlore.dev>
In-Reply-To: <245185@nixpkgs.nixlore.dev>
References: <245185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245185#issuecomment-1650186759
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't fiddled with the cert envs much and don't have the best sense of why this only manifests on  macOS--but I did look a little, so I'll leave some context.

- The behavior is implemented with these patches, which do indeed differ for darwin: https://github.com/NixOS/nixpkgs/blob/7250b5ac791b9ae992db9f82dfe6ef400c838b21/pkgs/development/libraries/openssl/default.nix#L247-L260

    relevant patches themselves:
    
    - https://github.com/NixOS/nixpkgs/blob/7250b5ac791b9ae992db9f82dfe6ef400c838b21/pkgs/development/libraries/openssl/3.0/nix-ssl-cert-file.patch
    - https://github.com/NixOS/nixpkgs/blob/7250b5ac791b9ae992db9f82dfe6ef400c838b21/pkgs/development/libraries/openssl/use-etc-ssl-certs-darwin.patch
    - https://github.com/NixOS/nixpkgs/blob/7250b5ac791b9ae992db9f82dfe6ef400c838b21/pkgs/development/libraries/openssl/use-etc-ssl-certs.patch

- Even after seeing how the patches differ between darwin and !darwin, it's unclear to me why this is working on Linux and not macOS. The only real thought I have is to see if this path is missing on macOS? 

    https://github.com/NixOS/nixpkgs/blob/7250b5ac791b9ae992db9f82dfe6ef400c838b21/pkgs/development/libraries/openssl/use-etc-ssl-certs-darwin.patch#L10
    
- There was a change in Nix to provide a config alternative to this env a few months ago (https://github.com/NixOS/nix/pull/8062). 

    There's no indication of whether there's long-term intent to deprecate the env, but the fact of the change (and its later necessity for very new macOS versions) does make me think nixpkgs is conspicuously coupled to a Nix implementation detail here.
