From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.google_auth: 1.20.1 -> 1.22.1
Date: Wed, 28 Oct 2020 21:12:24 +0000
Message-ID: <101029.rc513763803@nixpkgs.nixlore.dev>
In-Reply-To: <101029.patch.7c36b54ed908@nixpkgs.nixlore.dev>
References: <101029@nixpkgs.nixlore.dev> <101029.patch.7c36b54ed908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101029#discussion_r513763803
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google_cloud_bigquery/default.nix b/pkgs/development/python-modules/google_cloud_bigquery/default.nix
> @@ -1,30 +1,29 @@
> [...]
> +    proto-plus
> +    pyarrow
> +  ];
> +
> +  # prevent google directory from shadowing google imports
>    # call_api_applying_custom_retry_on_timeout requires credentials
>    # test_magics requires modifying sys.path
>    checkPhase = ''

maybe disable this test?
```
builder for '/nix/store/2nm6nj24sswksj2p5gw7myyddpbywg4l-python3.8-google-cloud-bigquery-2.1.0.drv' failed with exit code 1; last 10 log lines:
  E       datetime.datetime(4567, 1, 1, 0, 0)
  E
  E       + [datetime.datetime(4567, 1, 1, 0, 0), datetime.datetime(9999, 12, 31, 0, 0)]
  E       - [datetime.datetime(4567, 1, 1, 0, 0, tzinfo=<UTC>),
  E       -  datetime.datetime(9999, 12, 31, 0, 0, tzinfo=<UTC>)]

  tests/unit/test_table.py:2294: AssertionError
  =========================== short test summary info ============================
  FAILED tests/unit/test_table.py::TestRowIterator::test_to_dataframe_timestamp_out_of_pyarrow_bounds
  ========== 1 failed, 1372 passed, 54 skipped, 1 deselected in 14.60s ===========
```
