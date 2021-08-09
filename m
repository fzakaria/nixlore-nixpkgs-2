From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: make sure hydra builds zeroad-unwrapped
Date: Mon, 09 Aug 2021 21:26:17 +0000
Message-ID: <133289.c895561475@nixpkgs.nixlore.dev>
In-Reply-To: <133289@nixpkgs.nixlore.dev>
References: <133289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133289#issuecomment-895561475
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To build something, you need to obtain all dependencies... there's no need to know Hydra for this.

Some games are (easily) able to build the binaries without data (on Hydra etc.) and then wrap the result (in a separate derivation) with paths to the data, e.g. through environment variables.  EDIT: as the wrapping and data-building is cheap on CPU, end-machines can do that without any binary cache; additional tip is to make the data fixed-output.
