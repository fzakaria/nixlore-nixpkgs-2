From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tpm2: fix unconfigured fapi-config.json
Date: Sun, 09 Jul 2023 08:28:58 +0000
Message-ID: <240800.c1627646257@nixpkgs.nixlore.dev>
In-Reply-To: <240800@nixpkgs.nixlore.dev>
References: <240800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240800#issuecomment-1627646257
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, looking into it... the profiles shipped with tpm2-tss are meant as examples, meaning we probably should be pointing the config file to `/etc/tpm2-tss/fapi-profiles` and populating it with the example profiles, to make it easy to add to or override them. Might then be better to just create the default `/etc/tpm2-tss/fapi-config.json` file as well, instead of setting `TSS2_FAPICONF`. More generally, we should probably be creating `fapi-config.json` from module config directly, as there are several things in it that may need to be set.

We'll also need equivalent tmpfiles.d rules to the [upstream ones](https://github.com/tpm2-software/tpm2-tss/blob/master/dist/tmpfiles.d/tpm2-tss-fapi.conf.in), to ensure the configured system directories exist and have the correct permissions to be usable by members of `config.security.tpm2.tssGroup`.
