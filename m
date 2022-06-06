From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_deja-dup:_43.2_=E2=86=92_43.3?=
Date: Mon, 06 Jun 2022 00:55:45 +0000
Message-ID: <176489.c1146927008@nixpkgs.nixlore.dev>
In-Reply-To: <176489@nixpkgs.nixlore.dev>
References: <176489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176489#issuecomment-1146927008
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The app starts but switching to the **Restore** tab shows “Failed with an unknown error”. When I run deja-dup with `G_MESSAGES_DEBUG=all` in the environment I see:
```
(org.gnome.DejaDup:1614088): deja-dup-DEBUG: 02:46:05.278: DuplicityInstance.vala:131: Running the following duplicity (1614171) command: /nix/store/v1qryr9bkbpwmc3j4k2q4r8z7f0j9sdg-duplicity-0.8.20/bin/duplicity 'collection-status' 'gio+file:///run/media/jtojnar/gold' '--no-encryption' '--verbosity=9' '--timeout=120' '--archive-dir=/home/jtojnar/.cache/deja-dup' '--tempdir=/tmp'

(org.gnome.DejaDup:1614088): deja-dup-DEBUG: 02:46:05.279: DuplicityInstance.vala:227: duplicity (1614160) process killed
```
And when I run the command manually, it segfaults:
```
Using archive dir: /home/jtojnar/.cache/deja-dup/2b9e9b0a9539a19588e18dbe2cdc5845
Using backup name: 2b9e9b0a9539a19588e18dbe2cdc5845
GPG binary is gpg, version (2, 3, 4)
Import of duplicity.backends.adbackend Succeeded
Import of duplicity.backends.azurebackend Succeeded
Import of duplicity.backends.b2backend Succeeded
Import of duplicity.backends.boxbackend Failed: No module named 'boxsdk'
Import of duplicity.backends.cfbackend Succeeded
Import of duplicity.backends.dpbxbackend Succeeded
Import of duplicity.backends.gdocsbackend Succeeded
Import of duplicity.backends.gdrivebackend Succeeded
Import of duplicity.backends.giobackend Succeeded
Import of duplicity.backends.hsibackend Succeeded
Import of duplicity.backends.hubicbackend Succeeded
Import of duplicity.backends.idrivedbackend Succeeded
Import of duplicity.backends.imapbackend Succeeded
Import of duplicity.backends.jottacloudbackend Succeeded
Import of duplicity.backends.lftpbackend Succeeded
Import of duplicity.backends.localbackend Succeeded
Import of duplicity.backends.mediafirebackend Succeeded
Import of duplicity.backends.megabackend Succeeded
Import of duplicity.backends.megav2backend Succeeded
Import of duplicity.backends.megav3backend Succeeded
Import of duplicity.backends.multibackend Succeeded
Import of duplicity.backends.ncftpbackend Succeeded
Import of duplicity.backends.onedrivebackend Succeeded
Import of duplicity.backends.par2backend Succeeded
Import of duplicity.backends.pcabackend Succeeded
Import of duplicity.backends.pydrivebackend Succeeded
Import of duplicity.backends.rclonebackend Succeeded
Import of duplicity.backends.rsyncbackend Succeeded
Import of duplicity.backends.s3_boto3_backend Succeeded
Import of duplicity.backends.s3_boto_backend Succeeded
Import of duplicity.backends.ssh_paramiko_backend Succeeded
Import of duplicity.backends.ssh_pexpect_backend Succeeded
Import of duplicity.backends.swiftbackend Succeeded
Import of duplicity.backends.sxbackend Succeeded
Import of duplicity.backends.tahoebackend Succeeded
Import of duplicity.backends.webdavbackend Succeeded
/nix/store/zaghdk9grxnfsapaklggr1b9q1f0hzi0-python3.9-pygobject-3.42.1/lib/python3.9/site-packages/gi/types.py:217: Warning: g_param_spec_pool_lookup: assertion 'pool != NULL' failed
  _gi.type_register(cls, namespace.get('__gtype_name__'))
/nix/store/zaghdk9grxnfsapaklggr1b9q1f0hzi0-python3.9-pygobject-3.42.1/lib/python3.9/site-packages/gi/types.py:217: Warning: g_param_spec_pool_insert: assertion 'pool != NULL' failed
  _gi.type_register(cls, namespace.get('__gtype_name__'))
Using temporary directory /tmp/duplicity-nfz8x2rq-tempdir
Traceback (innermost last):
  File "/nix/store/v1qryr9bkbpwmc3j4k2q4r8z7f0j9sdg-duplicity-0.8.20/bin/..duplicity-wrapped-wrapped", line 88, in <module>
    with_tempdir(main)
  File "/nix/store/v1qryr9bkbpwmc3j4k2q4r8z7f0j9sdg-duplicity-0.8.20/bin/..duplicity-wrapped-wrapped", line 71, in with_tempdir
    fn()
  File "/nix/store/v1qryr9bkbpwmc3j4k2q4r8z7f0j9sdg-duplicity-0.8.20/lib/python3.9/site-packages/duplicity/dup_main.py", line 1540, in main
    action = commandline.ProcessCommandLine(sys.argv[1:])
  File "/nix/store/v1qryr9bkbpwmc3j4k2q4r8z7f0j9sdg-duplicity-0.8.20/lib/python3.9/site-packages/duplicity/commandline.py", line 1220, in ProcessCommandLine
    config.backend = backend.get_backend(args[0])
  File "/nix/store/v1qryr9bkbpwmc3j4k2q4r8z7f0j9sdg-duplicity-0.8.20/lib/python3.9/site-packages/duplicity/backend.py", line 223, in get_backend
    obj = get_backend_object(url_string)
  File "/nix/store/v1qryr9bkbpwmc3j4k2q4r8z7f0j9sdg-duplicity-0.8.20/lib/python3.9/site-packages/duplicity/backend.py", line 209, in get_backend_object
    return factory(pu)
  File "/nix/store/v1qryr9bkbpwmc3j4k2q4r8z7f0j9sdg-duplicity-0.8.20/lib/python3.9/site-packages/duplicity/backends/giobackend.py", line 87, in __init__
    op = DupMountOperation(self)
  File "/nix/store/v1qryr9bkbpwmc3j4k2q4r8z7f0j9sdg-duplicity-0.8.20/lib/python3.9/site-packages/duplicity/backends/giobackend.py", line 63, in __init__
    self.connect(u'ask-password', self.ask_password_cb)
 TypeError: <giobackend.DupMountOperation object at 0x7effc2a81c80 (duplicity+backends+giobackend+DupMountOperation at 0x7effbc006830)>: unknown signal name: ask-password

fish: Job 1, '/nix/store/v1qryr9bkbpwmc3j4k2q…' terminated by signal SIGSEGV (Address boundary error)
```
But that does not seem to be related to this update since it also crashes for me on b62ada4.
