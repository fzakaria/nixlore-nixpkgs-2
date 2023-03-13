From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Mon, 13 Mar 2023 19:19:31 +0000
Message-ID: <218450.r1337750361@nixpkgs.nixlore.dev>
In-Reply-To: <218450@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#pullrequestreview-1337750361
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the update @konradmalik, I had a quick look at the tests, in addition to the required patching, it seems `cli::prune::tests::test_prune` uses `git` and needs to be skipped too:

```nix
  checkFeatures = [ "clap_mangen" ];
  checkFlags = [
    "--skip=cli::plugins::ls::tests::test_plugin_list_urls"
    "--skip=cli::prune::tests::test_prune"
  ];
```

Some tests are still failing, but I have not had to time to look for the cause.
