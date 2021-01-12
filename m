From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Tue, 12 Jan 2021 14:34:59 +0000
Message-ID: <101445.c758696799@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-758696799
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That actually did work for me, though hopefully I was in the correct situation:
```
$ ls -l account.json keys/*.key
-rwx------ 1 acme nginx  215 Jan 12 10:55 account.json
-rwx------ 1 acme nginx  227 Jan 12 10:55 keys/<REDACTED>.key

$ systemctl start acme-<REDACTED>.service
Job for acme-<REDACTED>.service failed because the control process exited with error code.
See "systemctl status acme-<REDACTED>.service" and "journalctl -xe" for details.

$ journalctl -e
Jan 12 15:16:37 <REDACTED> acme-<REDACTED>-start[18364]: 2021/01/12 15:16:37 [INFO] [<REDACTED>] acme: Obtaining bundled SAN certificate
Jan 12 15:16:37 <REDACTED> acme-<REDACTED>-start[18364]: 2021/01/12 15:16:37 Could not obtain certificates:
Jan 12 15:16:37 <REDACTED> acme-<REDACTED>-start[18364]:         acme: error: 400 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:malformed :: JWS verification error, url:

$ mv account.json bak-account.json

$ systemctl start acme-<REDACTED>.service

$ journalctl -e
Jan 12 15:16:50 <REDACTED> acme-<REDACTED>-start[18400]: 2021/01/12 15:16:50 [INFO] acme: Registering account for <REDACTED>
[...]
Jan 12 15:16:58 <REDACTED> acme-<REDACTED>-start[18400]: 2021/01/12 15:16:58 [INFO] [<REDACTED>] Server responded with a certificate.

$ ls -l account.json keys/*.key
-rwx------ 1 acme nginx 215 Jan 12 15:16 account.json
-rwx------ 1 acme nginx 227 Jan 12 10:55 keys/<REDACTED>.key
```
After this, `account.json` was recreated with a different account ID, and the key remained the same. For what it's worth, the numeric ID is 3 **lower** in value than the backup. And as you can see, there was a little over 4 hours inbetween.

For some background, this is on EC2 and we provisioned this server today. We activated a configuration that requested 10 certificates in one go, and all went well there. Later, we had to change one of the nginx virtual hosts, so caused a new certificate request there. That one failed with the JWS verification error.

So ACME configuration was only changed twice: in the initial activation, and the later change. (Other activations did cause the services to rerun, just do nothing, because certs were up-to-date.)

Unfortunately, this is not a 1-certificate-scenario, and so doesn't rule out parallelism.

This machine is currently on nixpkgs aa5b9cd16b91d8a24681c3888951d7c3dc612314 on branch nixos-20.09.

I would expect an actually corrupt key on disk would cause a different error, because Lego would not be able to sign the request? It's my guess that we can rule out a corrupt key file.
