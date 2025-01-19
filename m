From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Sun, 19 Jan 2025 09:58:23 +0000
Message-ID: <208181.c2600788620@nixpkgs.nixlore.dev>
In-Reply-To: <208181@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#issuecomment-2600788620
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress update on this: I've locally rebased against #373113, and made the tests take both ESR and latest into account. Once that PR closes, I'll rebase again and undraft, because it's looking like it's time.

I'm happy to report that all {unit,integration} tests on {patched,unpatched} webapps for {mutable,mostly mutable,immutable,environment file} configs work for Mattermost {ESR,latest} on {MySQL,Postgres}, including plugin builds and migrations from ESR to latest. Have to test on ARM64 a little more, but it's pretty promising. The tests that we have to disable are fairly consistently the ones that use SMTP and Elasticsearch, plus a handful that seem plain broken.
