From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 17:16:14 +0000
Message-ID: <231065.c1775654267@nixpkgs.nixlore.dev>
In-Reply-To: <231065@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#issuecomment-1775654267
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As background information on how fastnetmon advanced uses mongodb/ferretdb in a normal setup:

It is used for storing the configuration. literally nothing else. The database has one collection with one document, containing the fastnetmon configuration.

In our NixOS module, this database is completely emptied and replaced on each boot by the fastnetmon-setup service, to mimic a declarative configuration.
