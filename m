From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme nixos test failure in apache httpd test cases
Date: Mon, 15 Mar 2021 00:45:44 +0000
Message-ID: <114751.c799017870@nixpkgs.nixlore.dev>
In-Reply-To: <114751@nixpkgs.nixlore.dev>
References: <114751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114751#issuecomment-799017870
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause is that the permissions on the configured webroot directory are wrong when switching from Nginx to httpd. Taking from a debug `ls` statement:
```
webserver # [  120.912565] acme-c.example.test-start[3221]: + ls -al /var/lib/acme/acme-challenge
webserver # [  120.925103] acme-c.example.test-start[3419]: total 12
webserver # [  120.926430] acme-c.example.test-start[3419]: drwxr-xr-- 3 acme     60 4096 Mar 14 23:17 .
webserver # [  120.928571] acme-c.example.test-start[3419]: drwxr-xr-x 9 acme acme   4096 Mar 14 23:18 ..
webserver # [  120.932055] acme-c.example.test-start[3419]: drwxr-xr-- 3 acme wwwrun 4096 Mar 14 23:17 .well-known
```
This subsequently causes 403 errors in httpd with the following error in the log:
```
[Sun Mar 14 23:19:17.849429 2021] [core:error] [pid 3224:tid 139926267979328] (13)Permission denied: [client 192.168.1.1:54946] AH00035: access to /.well-known/acme-challenge/DzI67iQ2o0vWgybU2LAruOhJicG-Qksa19FXbIregZM denied (filesystem path '/var/lib/acme/acme-challenge/.well-known') because search permissions are missing on a component of the path
```
There are 3 solutions, sorted by my own preference to implement:

- Change the UMask to 0022 (currently 0023) so that any group can read the folder.
- Fix the permissions in the acme module when renewals are run.
- Fix the permissions in the test suite.

Keeping [this previous discussion](https://github.com/NixOS/nixpkgs/pull/106857#discussion_r551013681) in mind, I feel that changing the UMask would be the best option that would "Just work" without affecting the potentially sensitive group permissions on the webroot. Also - it's a web directory which will effectively be readable by anyone (AKA anyone that visits the page) anyway. I'm not in favour of the last option as I feel fixing it for all users is important, and I would rather have this thread + take the flak for somewhat open permissions than break people's setups entirely.
