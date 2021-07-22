From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Thu, 22 Jul 2021 20:45:57 +0000
Message-ID: <130827.c885221005@nixpkgs.nixlore.dev>
In-Reply-To: <130827@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#issuecomment-885221005
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't it better to use substituteInPlace?

There are already paths scattered (and hard-coded) in three files. They may add another `dlopen` somewhere else at anytime.

I found in [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#setup-hook-autopatchelfhook) that there is a `runtimeDependencies` which would be added into RPATH by patchelf. Would it be better?
(Not sure how it behaves on darwin)
