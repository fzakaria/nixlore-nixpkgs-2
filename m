From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ctranslate2: add withOneDNN, withOpenblas, withRuy
Date: Thu, 15 Jun 2023 16:44:17 +0000
Message-ID: <237788.c1593399497@nixpkgs.nixlore.dev>
In-Reply-To: <237788@nixpkgs.nixlore.dev>
References: <237788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237788#issuecomment-1593399497
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, still the same error. Seems like faster-whisper does not like oneDNN. I'm on x86_64-linux.

Is there an easy way to test it?

> Also, not sure why you moved openmp to darwin only

It's not required on linux with `OPENMP_RUNTIME=COMP`, which is [the way they build it](https://github.com/OpenNMT/CTranslate2/blob/59d223abcc7e636c1c2956e62482bc3299cc7766/python/tools/prepare_build_environment_linux.sh#LL56C100-L56C119).

> and exposed withRuy, when we don't even have ruy packaged up

It doesn't require any extra dependencies according to [Build options](https://opennmt.net/CTranslate2/installation.html#build-options).
