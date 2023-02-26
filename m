From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ec2: don't populate nonexistent metadata files
Date: Sun, 26 Feb 2023 17:57:13 +0000
Message-ID: <218482.c1445420434@nixpkgs.nixlore.dev>
In-Reply-To: <218482@nixpkgs.nixlore.dev>
References: <218482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218482#issuecomment-1445420434
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested on an EC2 instance:
```
Feb 26 17:53:41 systemd[1]: Starting fetch-ec2-metadata.service...
Feb 26 17:53:41 fetch-ec2-metadata-start[17721]: (attempt 1/3) getting an EC2 instance metadata service v2 token...
Feb 26 17:53:41 fetch-ec2-metadata-start[17721]: (attempt 1/10) validating the EC2 instance metadata service v2 token...
Feb 26 17:53:41 fetch-ec2-metadata-start[17721]: getting EC2 instance metadata...
Feb 26 17:53:41 fetch-ec2-metadata-start[17734]: curl: (22) The requested URL returned error: 404
Feb 26 17:53:41 systemd[1]: fetch-ec2-metadata.service: Deactivated successfully.
Feb 26 17:53:41 systemd[1]: Finished fetch-ec2-metadata.service.
Feb 26 17:53:41 systemd[1]: fetch-ec2-metadata.service: Consumed 60ms CPU time, received 3.7K IP traffic, sent 2.6K IP traffic.
```

```
$ ls -lah /etc/ec2-metadata/
total 20K
drwxr-xr-x  2 root root 4.0K Feb 26 17:53 .
drwxr-xr-x 31 root root 4.0K Feb 26 17:53 ..
-rw-r--r--  1 root root    9 Feb 26 17:53 ami-manifest-path
-rw-r--r--  1 root root   44 Feb 26 17:53 hostname
-rw-r--r--  1 root root  388 Feb 26 17:53 public-keys-0-openssh-key
```
