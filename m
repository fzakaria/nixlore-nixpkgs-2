From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Mon, 22 Feb 2021 05:05:45 +0000
Message-ID: <106901.c783083899@nixpkgs.nixlore.dev>
In-Reply-To: <106901@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#issuecomment-783083899
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened https://github.com/teto/nixpkgs/pull/3 which adds expressions to build all three plugins. I'm not quite satisfied to merge upstream yet, but it's progress. At a minimum, I think we need to add some documentation about the expectations of directory structure of a Helm plugin, and maybe to add (back) a convenience function or two for building Helm plugins and plugin sets.

@jmatsushita and @arianvp, would you and your colleague please test my expressions on Darwin? A proper test includes, at least:
```bash
helm plugin list
helm s3 --help
helm diff --help
```

Ideally we'd get a proper test of helm-secrets on Darwin, too. It does work as expected on my NixOS machine with some private repos anyway.

Perhaps the dev key can be of use: https://github.com/mozilla/sops#test-with-the-dev-pgp-key
