From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iamy: enable tests
Date: Wed, 06 Apr 2022 08:42:51 +0000
Message-ID: <167501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167501
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iamy: enable tests

```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestIsSkippableManagedResource
=== RUN   TestIsSkippableManagedResource/myalias-123/iam/role/aws-service-role/spot.amazonaws.com/AWSServiceRoleForEC2Spot.yaml
=== RUN   TestIsSkippableManagedResource/AWSServiceRoleTest
=== RUN   TestIsSkippableManagedResource/my-example-role-ABCDEFGH1234567
=== RUN   TestIsSkippableManagedResource/myalias-123/iam/user/foo/billy.blogs.yaml
=== RUN   TestIsSkippableManagedResource/myalias-123/s3/my-bucket.yaml
=== RUN   TestIsSkippableManagedResource/myalias-123/iam/instance-profile/example.yaml
--- PASS: TestIsSkippableManagedResource (0.00s)
    --- PASS: TestIsSkippableManagedResource/myalias-123/iam/role/aws-service-role/spot.amazonaws.com/AWSServiceRoleForEC2Spot.yaml (0.00s)
    --- PASS: TestIsSkippableManagedResource/AWSServiceRoleTest (0.00s)
    --- PASS: TestIsSkippableManagedResource/my-example-role-ABCDEFGH1234567 (0.00s)
    --- PASS: TestIsSkippableManagedResource/myalias-123/iam/user/foo/billy.blogs.yaml (0.00s)
    --- PASS: TestIsSkippableManagedResource/myalias-123/s3/my-bucket.yaml (0.00s)
    --- PASS: TestIsSkippableManagedResource/myalias-123/iam/instance-profile/example.yaml (0.00s)
=== RUN   TestPolicyIsDetachedFromRoleBeforeUpdate
2022/04/06 08:41:12 Loading YAML IAM data from /build/source/iamy/testdata/awsdiff/testcase1-local
2022/04/06 08:41:12 Loading myalias-123/iam/role/testrole.yaml
2022/04/06 08:41:12 Loading YAML IAM data from /build/source/iamy/testdata/awsdiff/testcase1-remote
2022/04/06 08:41:12 Loading myalias-123/iam/policy/test.yaml
2022/04/06 08:41:12 Loading myalias-123/iam/role/testrole.yaml
--- PASS: TestPolicyIsDetachedFromRoleBeforeUpdate (0.00s)
=== RUN   TestCfnMangedResources
=== RUN   TestCfnMangedResources/With_fetched_CFN_resource_lists
=== RUN   TestCfnMangedResources/With_heuristic_matching
--- PASS: TestCfnMangedResources (0.00s)
    --- PASS: TestCfnMangedResources/With_fetched_CFN_resource_lists (0.00s)
    --- PASS: TestCfnMangedResources/With_heuristic_matching (0.00s)
=== RUN   TestNewAccountFromString
--- PASS: TestNewAccountFromString (0.00s)
=== RUN   TestNewAccountFromStringWithNoAlias
--- PASS: TestNewAccountFromStringWithNoAlias (0.00s)
=== RUN   TestRecursivelyNormaliseAwsPolicy
--- PASS: TestRecursivelyNormaliseAwsPolicy (0.00s)
=== RUN   TestNewPolicyDocumentFromJson
--- PASS: TestNewPolicyDocumentFromJson (0.00s)
=== RUN   TestRoundTrip
2022/04/06 08:41:12 Loading YAML IAM data from /build/source/iamy/testdata
2022/04/06 08:41:12 Skipping awsdiff/testcase1-local/myalias-123/iam/role/testrole.yaml
2022/04/06 08:41:12 Skipping awsdiff/testcase1-remote/myalias-123/iam/policy/test.yaml
2022/04/06 08:41:12 Skipping awsdiff/testcase1-remote/myalias-123/iam/role/testrole.yaml
2022/04/06 08:41:12 Loading myalias-123/iam/group/DevOps.yaml
2022/04/06 08:41:12 Loading myalias-123/iam/policy/TestPolicyAccess.yaml
2022/04/06 08:41:12 Loading myalias-123/iam/role/ecsInstanceRole.yaml
2022/04/06 08:41:12 Loading myalias-123/iam/user/foo/billy.blogs.yaml
2022/04/06 08:41:12 Loading myalias-123/s3/my-bucket.yaml
Creating tmp dir /build/loaddumpertest1037231014
2022/04/06 08:41:12 Dumping YAML IAM data to /build/loaddumpertest1037231014
--- PASS: TestRoundTrip (0.00s)
PASS
ok  	github.com/99designs/iamy/iamy	0.005s
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167501
base-commit: 1d574e00572d708741e4d543fd346593bb2fc360
