From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: unbreak on aarch64-darwin
Date: Mon, 02 Jan 2023 18:33:32 +0000
Message-ID: <208722.c1369139489@nixpkgs.nixlore.dev>
In-Reply-To: <208722@nixpkgs.nixlore.dev>
References: <208722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208722#issuecomment-1369139489
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for reference these are the failures

```
running 22 tests
test k2v::simple::test_simple ... FAILED
test k2v::batch::test_batch ... FAILED
test k2v::errorcodes::test_error_codes ... FAILED
test admin::test_admin_bucket_perms ... FAILED
test k2v::item::test_item_return_format ... FAILED
test k2v::poll::test_poll ... FAILED
test bucket::test_bucket_all ... FAILED
test k2v::item::test_items_and_indices ... FAILED
test s3::list::test_listmultipart ... FAILED
test s3::list::test_listobjectsv1 ... FAILED
test s3::list::test_listobjectsv2 ... FAILED
test s3::multipart::test_uploadlistpart ... FAILED
test s3::multipart::test_uploadpartcopy ... FAILED
test s3::objects::test_deleteobject ... FAILED
test s3::objects::test_getobject ... FAILED
test s3::objects::test_putobject ... FAILED
test s3::simple::test_simple ... FAILED
test s3::streaming_signature::test_create_bucket_streaming ... FAILED
test s3::streaming_signature::test_put_website_streaming ... FAILED
test s3::streaming_signature::test_putobject_streaming ... FAILED
test s3::website::test_website_s3_api ... FAILED
test s3::website::test_website ... FAILED

failures:

---- k2v::simple::test_simple stdout ----
thread 'k2v::simple::test_simple' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- k2v::batch::test_batch stdout ----
thread 'k2v::batch::test_batch' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- k2v::errorcodes::test_error_codes stdout ----
thread 'k2v::errorcodes::test_error_codes' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- admin::test_admin_bucket_perms stdout ----
thread 'admin::test_admin_bucket_perms' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- k2v::item::test_item_return_format stdout ----
thread 'k2v::item::test_item_return_format' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- k2v::poll::test_poll stdout ----
thread 'k2v::poll::test_poll' panicked at 'Command exited with code 1: Could not assign garage node layout', src/garage/tests/common/ext/process.rs:46:31
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- bucket::test_bucket_all stdout ----
thread 'bucket::test_bucket_all' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

---- k2v::item::test_items_and_indices stdout ----
thread 'k2v::item::test_items_and_indices' panicked at 'Once instance has previously been poisoned', src/garage/tests/common/garage.rs:215:19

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


failures:
    admin::test_admin_bucket_perms
    bucket::test_bucket_all
    k2v::batch::test_batch
    k2v::errorcodes::test_error_codes
    k2v::item::test_item_return_format
    k2v::item::test_items_and_indices
    k2v::poll::test_poll
    k2v::simple::test_simple
    s3::list::test_listmultipart
    s3::list::test_listobjectsv1
    s3::list::test_listobjectsv2
    s3::multipart::test_uploadlistpart
    s3::multipart::test_uploadpartcopy
    s3::objects::test_deleteobject
    s3::objects::test_getobject
    s3::objects::test_putobject
    s3::simple::test_simple
    s3::streaming_signature::test_create_bucket_streaming
    s3::streaming_signature::test_put_website_streaming
    s3::streaming_signature::test_putobject_streaming
    s3::website::test_website
    s3::website::test_website_s3_api

test result: FAILED. 0 passed; 22 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.07s
```

looks like they're due to a impurity or something
