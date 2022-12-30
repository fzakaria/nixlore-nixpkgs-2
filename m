From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Garage 0.8+ do not build on Darwin
Date: Fri, 30 Dec 2022 14:09:45 +0000
Message-ID: <208366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208366
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `garage_0_8` introduced in this PR https://github.com/NixOS/nixpkgs/pull/196195 on Darwin (x86 or aarch64)
2. failed tests

### Build log
```

failures:

---- k2v::item::test_items_and_indices stdout ----
thread 'k2v::item::test_items_and_indices' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- admin::test_admin_bucket_perms stdout ----
thread 'admin::test_admin_bucket_perms' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- k2v::poll::test_poll stdout ----
thread 'k2v::poll::test_poll' panicked at 'Command exited with code 1: Could not assign garage node layout', src/garage/tests/common/ext/process.rs:46:31
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- k2v::batch::test_batch stdout ----
thread 'k2v::batch::test_batch' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- bucket::test_bucket_all stdout ----
thread 'bucket::test_bucket_all' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- k2v::item::test_item_return_format stdout ----
thread 'k2v::item::test_item_return_format' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- k2v::errorcodes::test_error_codes stdout ----
thread 'k2v::errorcodes::test_error_codes' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- k2v::simple::test_simple stdout ----
thread 'k2v::simple::test_simple' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::list::test_listmultipart stdout ----
thread 's3::list::test_listmultipart' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::list::test_listobjectsv1 stdout ----
thread 's3::list::test_listobjectsv1' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::list::test_listobjectsv2 stdout ----
thread 's3::list::test_listobjectsv2' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::multipart::test_uploadlistpart stdout ----
thread 's3::multipart::test_uploadlistpart' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::multipart::test_uploadpartcopy stdout ----
thread 's3::multipart::test_uploadpartcopy' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::objects::test_deleteobject stdout ----
thread 's3::objects::test_deleteobject' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::objects::test_getobject stdout ----
thread 's3::objects::test_getobject' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::objects::test_putobject stdout ----
thread 's3::objects::test_putobject' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::simple::test_simple stdout ----
thread 's3::simple::test_simple' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::streaming_signature::test_create_bucket_streaming stdout ----
thread 's3::streaming_signature::test_create_bucket_streaming' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::streaming_signature::test_put_website_streaming stdout ----
thread 's3::streaming_signature::test_put_website_streaming' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::streaming_signature::test_putobject_streaming stdout ----
thread 's3::streaming_signature::test_putobject_streaming' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::website::test_website_s3_api stdout ----
thread 's3::website::test_website_s3_api' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- s3::website::test_website stdout ----
thread 's3::website::test_website' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19
```

### Additional context

I discussed with upstream and got this information:
> Once instance was poisonned indicatez that the garage server launched for the tests stopped unexpectedly
> Can be because the garage binary in $PATH isn't the correct one
> (The integration tests spawns a separate process that acts as a garage server, the garage server itself is not embedded in the task so it uses exec)
> If you want to debug more througklthoroughly, you can instrument the code of the integration testing framework in src/garage/tests

### Notify maintainers

@NickCao @0x4A6F @teutat3s

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208366
