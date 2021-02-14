From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Sun, 14 Feb 2021 16:14:48 +0000
Message-ID: <112322.c778799873@nixpkgs.nixlore.dev>
In-Reply-To: <112322@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#issuecomment-778799873
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work! I think this PR is in better shape than the previous one as it would support a wider range of use cases.

I believe we can do with fewer suboptions though, considering that the easiest way to configure this module would be to generate it using `step ca init` and import it using `builtins.fromJSON`. So instead of trying to describe every option in `ca.json`, it'd be more helpful if we document how to configure this module in `settings.description`. Reducing the number of suboptions would also improve maintainability, because keeping the options accurate and in sync with upstream would require constant effort.

> How can I type the provisioners option where the type option defines the available other options. 

You could create custom types, but I think `listOf anything` is enough.
