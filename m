From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Sat, 20 Feb 2021 01:43:58 +0000
Message-ID: <110784.c782518314@nixpkgs.nixlore.dev>
In-Reply-To: <110784@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#issuecomment-782518314
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Yes, I've verified that it works with NixOps. If a normal instance is set up, the service fails I expected:
```
Feb 20 01:35:12 fetch-instance-ssh-keys[684]: Fetching authorized keys...
Feb 20 01:35:12 fetch-instance-ssh-keys[686]: --2021-02-20 01:35:12--  http://metadata.google.internal/computeMetadata/v1/instance/attributes/sshKeys
Feb 20 01:35:12 fetch-instance-ssh-keys[686]: Resolving metadata.google.internal (metadata.google.internal)... 169.254.169.254
Feb 20 01:35:12 fetch-instance-ssh-keys[686]: Connecting to metadata.google.internal (metadata.google.internal)|169.254.169.254|:80... connected.
Feb 20 01:35:12 fetch-instance-ssh-keys[686]: HTTP request sent, awaiting response... 404 Not Found
Feb 20 01:35:12 fetch-instance-ssh-keys[686]: 2021-02-20 01:35:12 ERROR 404: Not Found.
Feb 20 01:35:12 fetch-instance-ssh-keys.service: Main process exited, code=exited, status=8/n/a
Feb 20 01:35:12 fetch-instance-ssh-keys.service: Failed with result 'exit-code'.
Feb 20 01:35:12 Failed to start Fetch host keys and authorized_keys for root user.
```
This is of course not fatal, since no other units depend on the service, but the user will see a service failure at instance boot.
