From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: add mkAllocModule
Date: Thu, 21 Sep 2023 22:39:33 +0000
Message-ID: <248736.r1638810098@nixpkgs.nixlore.dev>
In-Reply-To: <248736@nixpkgs.nixlore.dev>
References: <248736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248736#pullrequestreview-1638810098
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd say it's generally an anti-pattern to use functions to return modules. Instead you can define a single re-usable option like `portAllocators.<name>`, which any module that needs to allocate ports can set (to pass inputs) and read from (to get the output).

This also makes it much easier to have discoverable documentation for the available options, since the option system gives you that by default.
