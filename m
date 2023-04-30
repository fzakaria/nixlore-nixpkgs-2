From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] syncthing: add support for untrusted devices
Date: Sun, 30 Apr 2023 20:09:44 +0000
Message-ID: <205653.c1529129014@nixpkgs.nixlore.dev>
In-Reply-To: <205653@nixpkgs.nixlore.dev>
References: <205653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205653#issuecomment-1529129014
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Xyz00777 the core of the PR is to avoid leaking the encryption secret in the nix store so the generated configuration is patched after being generated from the options and before getting applied.

I absolutely agree with the introduction of the `settings` option but I don't know if I have the time to reshape this PR after the merge of #226088  because it currently have options nested inside the folder structure and they can't be directly rendered as part of `settings`
