From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: add database.* options
Date: Sat, 30 Jan 2021 20:05:37 +0000
Message-ID: <108906.r579803940@nixpkgs.nixlore.dev>
In-Reply-To: <108906@nixpkgs.nixlore.dev>
References: <108906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108906#pullrequestreview-579803940
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks very good, thank you for your efforts!

I spotted one issue: Special characters in the password are not escaped properly. Once it has to be quoted for the purposes of protecting it from shell expansion (and to be SQL-safe), the second time so that DATABASE_URL is always a valid url.

Unfortunately, I don't know the recommend nixpkgs way of quoting. Perhaps others can weigh in on this question?

In any case, this problem existed also before this pull request.
