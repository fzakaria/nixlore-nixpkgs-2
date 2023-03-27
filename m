From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Mon, 27 Mar 2023 12:58:10 +0000
Message-ID: <223056.c1485066982@nixpkgs.nixlore.dev>
In-Reply-To: <223056@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#issuecomment-1485066982
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I suggest is basically
> 
> Parse the version from the pip file
> For each of the two packages, create an attrset which the keys are the version and the value is the hash and index it with the version you parsed from the pip file
> If upstream change the version in the requirements.txt then the build will fail in eval time and someone will have to put the hash of the new version in the attrset.

@lucasew 
Ok, I get what you mean. However it seems very artisanal to me.
I am not able to find any similar approach in nixpkgs.
Moreover, I cannot think of an easy way to parse the requirements file.
Would you do it manually (`readFile` + string manipulation + list filtering etc) ?
