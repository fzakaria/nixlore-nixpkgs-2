From: "toddmowen" <toddmowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensearch-cli cannot find java "in bundled sdk"
Date: Thu, 05 Sep 2024 06:11:44 +0000
Message-ID: <237057.c2330682138@nixpkgs.nixlore.dev>
In-Reply-To: <237057@nixpkgs.nixlore.dev>
References: <237057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237057#issuecomment-2330682138
X-GitHub-Login: toddmowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a fair bit of investigation, I believe the confusion here is because "`opensearch-cli` bundled with the distribution" (in the words used in the screenshot above) and `opensearch-cli` provided by the new package added in #277065 are _two completely different programs_.

The first one (which has now been deleted from the `opensearch` nix package) is merely a 32-line bash script that is used to set some java-related environment variables. Removing it is the cause of #319323 (`opensearch-plugin` tool no longer works).
