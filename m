From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] paperless-ngx: 1.6.0 -> 1.7.1
Date: Thu, 28 Apr 2022 13:52:49 +0000
Message-ID: <170781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170781
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit:** This PR is now ready to merge

### Old PR description

I gave this a quick shot, here are some preliminary results.

Changes in `requirements.txt` from 1.6.0 to 1.7.1:
```
# Added pkgs:
anyio
pdf2image
pyzbar
sniffio

# Changed pkgs:
psycopg2-binary -> psycopg2
```
I've only added pkgs `pdf2image`, `pyzbar`. These are the only new pkgs that are used directly by paperless (i.e., they are not a transitive dependency).

With this PR, one `paperless-ngx` tests is failing. (**Edit: Updating 1.7.0 -> 1.7.1 fixed a previously failing test**)
I'm happy to accept patches.
```
paperless-ngx> ――――――――――――――――――――――― TestConsumer.testNormalOperation ―――――――――――――――――――――――
paperless-ngx> [gw2] linux -- Python 3.9.12 /nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin/python3.9
paperless-ngx> self = <documents.tests.test_consumer.TestConsumer testMethod=testNormalOperation>
paperless-ngx>     @override_settings(PAPERLESS_FILENAME_FORMAT=None, TIME_ZONE="America/Chicago")
paperless-ngx>     def testNormalOperation(self):
paperless-ngx>         filename = self.get_test_file()
paperless-ngx>         document = self.consumer.try_consume_file(filename)
paperless-ngx>         self.assertEqual(document.content, "The Text")
paperless-ngx>         self.assertEqual(
paperless-ngx>             document.title,
paperless-ngx>             os.path.splitext(os.path.basename(filename))[0],
paperless-ngx>         )
paperless-ngx>         self.assertIsNone(document.correspondent)
paperless-ngx>         self.assertIsNone(document.document_type)
paperless-ngx>         self.assertEqual(document.filename, "0000001.pdf")
paperless-ngx>         self.assertEqual(document.archive_filename, "0000001.pdf")
paperless-ngx>         self.assertTrue(os.path.isfile(document.source_path))
paperless-ngx>         self.assertTrue(os.path.isfile(document.thumbnail_path))
paperless-ngx>         self.assertTrue(os.path.isfile(document.archive_path))
paperless-ngx>         self.assertEqual(document.checksum, "42995833e01aea9b3edee44bbfdd7ce1")
paperless-ngx>         self.assertEqual(document.archive_checksum, "62acb0bcbfbcaa62ca6ad3668e4e404b")
paperless-ngx>         self.assertFalse(os.path.isfile(filename))
paperless-ngx>         self._assert_first_last_send_progress()
paperless-ngx> >       self.assertEqual(document.created.tzinfo, zoneinfo.ZoneInfo("America/Chicago"))
paperless-ngx> E       AssertionError: <DstTzInfo 'America/Chicago' CDT-1 day, 19:00:00 DST> != zoneinfo.ZoneInfo(key='America/Chicago')
paperless-ngx> src/documents/tests/test_consumer.py:349: AssertionError
paperless-ngx> ----------------------------- Captured stderr call -----------------------------
paperless-ngx> [2022-05-29 10:56:22,769] [INFO] [paperless.consumer] Consuming sample.pdf
paperless-ngx> [2022-05-29 10:56:22,801] [INFO] [paperless.consumer] Document 2022-05-29 sample consumption finished
paperless-ngx> ------------------------------ Captured log call -------------------------------
paperless-ngx> INFO     paperless.consumer:loggers.py:21 Consuming sample.pdf
paperless-ngx> DEBUG    paperless.consumer:loggers.py:21 Detected mime type: application/pdf
paperless-ngx> DEBUG    paperless.consumer:loggers.py:21 Parser: DummyParser
paperless-ngx> DEBUG    paperless.consumer:loggers.py:21 Parsing sample.pdf...
paperless-ngx> DEBUG    paperless.consumer:loggers.py:21 Generating thumbnail for sample.pdf...
paperless-ngx> DEBUG    paperless.classifier:classifier.py:32 Document classification model does not exist (yet), not performing automatic matching.
paperless-ngx> DEBUG    paperless.consumer:loggers.py:21 Saving record to database
paperless-ngx> DEBUG    paperless.consumer:loggers.py:21 Deleting file /build/tmp7sg8t13f/sample.pdf
paperless-ngx> DEBUG    paperless.parsing:loggers.py:21 Deleting directory /build/tmp7sg8t13f/paperless-if2x7q1k
paperless-ngx> INFO     paperless.consumer:loggers.py:21 Document 2022-05-29 sample consumption finished
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170781
base-commit: ae0df5d38afdb0be90973ddd42b1c9b1059464fd
