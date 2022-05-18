From: "bolt12" <bolt12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added all current available AWS regions
Date: Wed, 18 May 2022 13:38:54 +0000
Message-ID: <172855.c1130030792@nixpkgs.nixlore.dev>
In-Reply-To: <172855@nixpkgs.nixlore.dev>
References: <172855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172855#issuecomment-1130030792
X-GitHub-Login: bolt12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AmineChikhaoui you'd have to enable all regions since this PR adds all regions currently available. There's also something else that might be needed to do which has to do with this warning on the Enable Regions dashboard:

> AWS recommends using regional AWS Security Token Service (STS) endpoints to reduce latency. Session tokens from regional STS endpoints are valid in all AWS Regions. If you use regional STS endpoints, no action is required.
>
> Session tokens from the global STS endpoint (https://sts.amazonaws.com) are valid only in AWS Regions that are enabled by default. If you intend to enable a new Region for your account, you can either use session tokens from regional STS endpoints or activate the global STS endpoint to issue session tokens that are valid in all AWS Regions. You can do this in[ Account Settings](https://us-east-1.console.aws.amazon.com/iam/home#/account_settings) in the IAM console.
>
> Session tokens that are valid in all AWS Regions are larger. If you store session tokens, these larger tokens might affect your systems. [Learn more](https://docs.aws.amazon.com/console/iam/region-session-tokens-size)

So this might be need enabling as well
