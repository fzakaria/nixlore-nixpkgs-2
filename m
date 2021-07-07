From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Wed, 07 Jul 2021 12:02:35 +0000
Message-ID: <121711.c875545548@nixpkgs.nixlore.dev>
In-Reply-To: <121711@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#issuecomment-875545548
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aah, that explains why it worked indeed ;)

I guess it will only break when the preamble in the `config.json` does not exist (after update and garbage collection).

Also forgot to mention this line where the config is being updated:

https://github.com/textext/textext/blob/2f1e11c6671756d4693ad497d9f5b28d0e51e214/textext/base.py#L417-L420

The file existence check might rescue it but only after the next edit and the empty string in config would have to make the program use the preamble from the default config. We should probably test that.
