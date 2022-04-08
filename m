From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grub legacy: remove
Date: Fri, 08 Apr 2022 19:49:59 +0000
Message-ID: <167204.c1093299912@nixpkgs.nixlore.dev>
In-Reply-To: <167204@nixpkgs.nixlore.dev>
References: <167204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167204#issuecomment-1093299912
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > An "AWS expert" advice may be needed here to better understand the issue.
> 
> Do we have one of those?

I am *not* an AWS expert.  Also, I am *not* a grub expert.

I do use NixOS on AWS, though.  I am somewhat familiar with two virtualization schemes AWS offers - PV and HVM.

There used to be more reason to prefer PV over HVM but nowadays I usually simplify the comparison to  "HVM is better".

https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/UserProvidedKernels.html#Paravirtual_instances explains some of the details related to how PV instances are booted.  According to that page, PV instances are booted with a "patched GNU GRUB 0.97".

If the question is "Will *any* AWS configuration break if NixOS forces GRUB 2?" then I'm pretty sure the answer is yes.

If NixOS is willing to break some configurations in order to simplify maintenance or realize some other development benefits, some relevant facts to consider are...

* PV used to perform some workloads faster than HVM but if any such cases remain now they are very obscure
* All instance types are available in all data centers as HVM and only some are available in some data centers as PV
* AMIs are created as PV AMIs or HVM AMIs (so if NixOS is not offering PV AMIs then GRUB 1 is already irrelevant as far as the "official" NixOS AMIs are concerned)
* Amazon [recommends HVM](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/virtualization_types.html):
  > For the best performance, we recommend that you use current generation instance types and HVM AMIs when you launch your instances

Hope this helps.
