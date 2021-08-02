From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-server: 3.8.9 -> 3.9.1
Date: Mon, 02 Aug 2021 13:48:45 +0000
Message-ID: <132416.c891042706@nixpkgs.nixlore.dev>
In-Reply-To: <132416@nixpkgs.nixlore.dev>
References: <132416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132416#issuecomment-891042706
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a hint:
```
machine # [   32.475751] rabbitmq-server[799]: 2021-08-02 13:45:54.253144+00:00 [info] <0.295.0> Enabling free disk space monitoring
machine # [   32.477911] rabbitmq-server[799]: 2021-08-02 13:45:54.253202+00:00 [info] <0.295.0> Disk free limit set to 50MB
machine # [   32.515528] rabbitmq-server[799]: 2021-08-02 13:45:54.292539+00:00 [info] <0.295.0> Free disk space is insufficient. Free bytes: 14336000. Limit: 50000000
machine # [   32.518810] rabbitmq-server[799]: 2021-08-02 13:45:54.292688+00:00 [warn] <0.291.0> disk resource limit alarm set on node rabbit@machine.
machine # [   32.521763] rabbitmq-server[799]: 2021-08-02 13:45:54.292688+00:00 [warn] <0.291.0>
machine # [   32.527227] rabbitmq-server[799]: 2021-08-02 13:45:54.292688+00:00 [warn] <0.291.0> **********************************************************
machine # [   32.531241] rabbitmq-server[799]: 2021-08-02 13:45:54.292688+00:00 [warn] <0.291.0> *** Publishers will be blocked until this alarm clears ***
machine # [   32.533509] rabbitmq-server[799]: 2021-08-02 13:45:54.292688+00:00 [warn] <0.291.0> **********************************************************
```
The amount of free space is different though on CI than on my local machine. So probably the amount of free disk space is not deterministic, and can sometimes be too little that the disk is full (and thus the failure from above occurs).
