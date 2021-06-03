From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: disable trigger limit for systemd socket
Date: Thu, 03 Jun 2021 21:31:50 +0000
Message-ID: <103946.r675740413@nixpkgs.nixlore.dev>
In-Reply-To: <103946@nixpkgs.nixlore.dev>
References: <103946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103946#pullrequestreview-675740413
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is worth merging. I actually believe I've encountered this in April:

```
…
Apr 13 00:50:39 natto systemd[1]: sshd.socket: Too many incoming connections (64), dropping connection.
Apr 13 00:50:39 natto systemd[1]: sshd.socket: Too many incoming connections (64), dropping connection.
Apr 13 00:50:39 natto systemd[1]: sshd.socket: Too many incoming connections (64), dropping connection.
Apr 13 00:50:40 natto systemd[1]: sshd.socket: Trigger limit hit, refusing further activation.
Apr 13 00:50:40 natto systemd[1]: sshd.socket: Failed with result 'trigger-limit-hit'.
Apr 13 00:50:40 natto systemd[1]: sshd.socket: Consumed 1min 3.131s CPU time, received 209.8G IP traffic, sent 9.8G IP traffic.
Apr 20 18:54:51 natto systemd[1]: Listening on SSH Socket.
```

I had physical access to the host on the 20th and could restart sshd.

Reviewed-by: rycee <rycee@users.noreply.github.com>
