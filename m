From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSUserEnvBubblewrap: mount vulkan ICDs
Date: Sun, 22 Aug 2021 05:19:24 +0000
Message-ID: <135024.c903215454@nixpkgs.nixlore.dev>
In-Reply-To: <135024@nixpkgs.nixlore.dev>
References: <135024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135024#issuecomment-903215454
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh cool, this looks like it might be a cleaner solution than my PR. I'll try and test this later.
> 
> Also, would the 32 bit files (under /run/opengl-driver-32) need to be mounted this way as well?

Currently no, The unfortunate reality is that the file is named the same `nvidia_icd.json`, so one will overwrite the other... We could start installing the drivers with the arch suffixed, similar to mesa which has `radeon_icd.x86_64.json`
