From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 29 Apr 2026 21:52:15 +0000
Message-ID: <225743.c4347808404@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-4347808404
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took the time to track down the last two major issues in my system: The camera breaking after a hibernate/resume cycle, and the image cutting out sometimes. These patches work well for my machine, and fully fix the issues at (what I presume) the source. I am not (yet) familiar with the process of upstreaming kernel patches and dealing with Intel developers though.

Anyway on NixOS it is trivial to apply the patches yourself. What follows are my (and the AI's, disclosure) analyses and fixes for both issues.

 - LJCA S4 Hibernate/Resume: https://gist.github.com/StarGate01/5ec1bf35f8453844a06385ada3aa60c0
 - OV2740 sensor config: https://gist.github.com/StarGate01/128f2f650fff2cdb5353cae4f94c7297

Happy to hear any test reports! I am running on a ThinkPad X1 Yoga Gen 8 (IPU6EP / Alder Lake), kernel 7.0.1

I am open to discussion how these could be included in nixpkgs, or how we could get them into the respective upstream projects.

Related:
 - https://github.com/intel/ivsc-driver/issues/32
 - https://github.com/intel/ivsc-driver/issues/49
 - https://github.com/intel/ipu6-drivers/issues/107
 - https://github.com/intel/ipu6-drivers/issues/407
