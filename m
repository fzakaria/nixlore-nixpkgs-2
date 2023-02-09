From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] amend! python310Packages.bokeh: 2.4.3 -> 3.2.0
Date: Thu, 09 Feb 2023 00:01:33 +0000
Message-ID: <215406.patch.7a25d82fe5d2@nixpkgs.nixlore.dev>
In-Reply-To: <215406@nixpkgs.nixlore.dev>
References: <215406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215406/commits/7a25d82fe5d2ce649dea44503ee31d43fefeabb2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.bokeh: 2.4.3 -> 3.2.1

https://docs.bokeh.org/en/latest/docs/releases.html#release-3-2-1

Changes the build to a source build and enables tests.

To enable the tests we have to fetch the sources from Git, which in turn
requires us to build the static files from source.

Bokeh uses setuptools-git-versioning, which has no version override, so
we also fix the broken fallback version in the package metadata.

We skip sampledata tests, because that would require an additional
download, and we skip selenium tests because they are crashing with
chromium/chromedriver and getting out of sync with geckodriver/firefox.
