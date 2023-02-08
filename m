From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Wed, 08 Feb 2023 01:37:47 +0000
Message-ID: <215158.c1421807889@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#issuecomment-1421807889
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw the limits error, and I fixed it on my NixOS machine by setting `security.pam.loginLimits` like you suggested:
```
  security.pam.loginLimits = [
    {
      domain = "*";
      item = "rtprio";
      type = "-";
      value = "2";
    }
  ];
```
I'm not sure we can fix it from within `nixpkgs` (as opposed to `NixOS`), and I also don't think it's a huge problem because from what i understand from the error message, the only issue is that it might run slower when the system is heavily loaded:
```
This VM uses a separate heartbeat thread to update its internal clock
and handle events.  For best operation, this thread should run at a
higher priority, however the VM was unable to change the priority.  The
effect is that heavily loaded systems may experience some latency
issues.  If this occurs, please create the appropriate configuration
file in /etc/security/limits.d/ as shown below:
```
If someone wanted to make a NixOS service for running squeak, I think it would make sense to set the limit appropriately there to get rid of the message, but I think that's a separate endeavor.
