From: "kwbauson" <kwbauson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: allow adding custom runner name suffix
Date: Tue, 14 Feb 2023 01:24:53 +0000
Message-ID: <210576.c1428964801@nixpkgs.nixlore.dev>
In-Reply-To: <210576@nixpkgs.nixlore.dev>
References: <210576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210576#issuecomment-1428964801
X-GitHub-Login: kwbauson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What's the advantage of this vs doing it in nix?
> 
> Yeah, the complexity of this module has grown more than I would like already... this change doesn't help lower the complexity.

Yeah I don't love that I've had to do this, but unfortunately from what I can tell GitHub rejects multiple runners with the same name (I haven't found documentation except this [thread](https://github.com/orgs/community/discussions/26258#discussioncomment-3251019)). My use case is that I want multiple runner instances in each machine of an AWS autoscaling group, so I can't use the `nixos` defined hostname since it'll just be the same for each autoscaling instance. But by not setting the hostname at all `$HOSTNAME` is the AWS assigned hostname, allowing me to have a setup like this in github:
![image](https://user-images.githubusercontent.com/8549498/218613944-13e154d0-fb27-44bc-a91c-5f72a20982d2.png)
which is two auto-scaled machines with four runners each.

Hope that makes sense, and if you have any alternatives I'm all ears! Injecting from bash feels a bit gross :sweat_smile:
