From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 21:12:38 +0000
Message-ID: <259039.c1747649298@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747649298
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at all the glibc code affected by AT_SECURE, out of curiosity about what mitigations we give up for executables that gain capabilities through the wrapper but run with their original EUGID.

  * `GETTEXT_LOG_UNTRANSLATED` is not honoured in secure mode. We should probably drop that.
  * some other gettext code that restricts locale paths: unsure what the deal here is.
  * the dynamic linker gets a bit more strict about paths in DSOs in secure mode: doesn't seem super relevant since we use absolute rpaths everywhere
  * some stuff around early binding and relro: AFAICT the default stdenv hardening enforces bindnow+relro
