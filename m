From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: enable unit tests
Date: Mon, 06 Mar 2023 11:13:13 +0000
Message-ID: <192962.c1455938946@nixpkgs.nixlore.dev>
In-Reply-To: <192962@nixpkgs.nixlore.dev>
References: <192962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192962#issuecomment-1455938946
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are going to disable the tests on aarch64-linux for the time being.

I did a few tests build on the community build to get more debug information, that we could report upstream.

##### doh_test

```
============================================
   BIND 9.18.12: tests/isc/test-suite.log
============================================

# TOTAL: 32
# PASS:  31
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: doh_test
==============

[==========] Running 61 test(s).
[ RUN      ] mock_doh_uv_tcp_bind
[       OK ] mock_doh_uv_tcp_bind
[ RUN      ] doh_parse_GET_query_string
[       OK ] doh_parse_GET_query_string
[ RUN      ] doh_base64url_to_base64
[       OK ] doh_base64url_to_base64
[ RUN      ] doh_base64_to_base64url
[       OK ] doh_base64_to_base64url
[ RUN      ] doh_path_validation
[       OK ] doh_path_validation
[ RUN      ] doh_connect_makeuri
[       OK ] doh_connect_makeuri
[ RUN      ] doh_noop_POST
[       OK ] doh_noop_POST
[ RUN      ] doh_noop_GET
[       OK ] doh_noop_GET
[ RUN      ] doh_noresponse_POST
[       OK ] doh_noresponse_POST
[ RUN      ] doh_noresponse_GET
[       OK ] doh_noresponse_GET
[ RUN      ] doh_timeout_recovery_POST
[       OK ] doh_timeout_recovery_POST
[ RUN      ] doh_timeout_recovery_GET
[       OK ] doh_timeout_recovery_GET
[ RUN      ] doh_recv_one_POST
[       OK ] doh_recv_one_POST
[ RUN      ] doh_recv_one_GET
[       OK ] doh_recv_one_GET
[ RUN      ] doh_recv_one_POST_TLS
[       OK ] doh_recv_one_POST_TLS
[ RUN      ] doh_recv_one_GET_TLS
[       OK ] doh_recv_one_GET_TLS
[ RUN      ] doh_recv_one_POST_quota
[       OK ] doh_recv_one_POST_quota
[ RUN      ] doh_recv_one_GET_quota
[       OK ] doh_recv_one_GET_quota
[ RUN      ] doh_recv_one_POST_TLS_quota
[       OK ] doh_recv_one_POST_TLS_quota
[ RUN      ] doh_recv_one_GET_TLS_quota
[       OK ] doh_recv_one_GET_TLS_quota
[ RUN      ] doh_recv_two_POST
[       OK ] doh_recv_two_POST
[ RUN      ] doh_recv_two_GET
[       OK ] doh_recv_two_GET
[ RUN      ] doh_recv_two_POST_TLS
[       OK ] doh_recv_two_POST_TLS
[ RUN      ] doh_recv_two_GET_TLS
[       OK ] doh_recv_two_GET_TLS
[ RUN      ] doh_recv_two_POST_quota
[       OK ] doh_recv_two_POST_quota
[ RUN      ] doh_recv_two_GET_quota
[       OK ] doh_recv_two_GET_quota
[ RUN      ] doh_recv_two_POST_TLS_quota
[       OK ] doh_recv_two_POST_TLS_quota
[ RUN      ] doh_recv_two_GET_TLS_quota
[       OK ] doh_recv_two_GET_TLS_quota
[ RUN      ] doh_recv_send_GET
[       OK ] doh_recv_send_GET
[ RUN      ] doh_recv_send_POST
[       OK ] doh_recv_send_POST
[ RUN      ] doh_recv_send_GET_TLS
[       OK ] doh_recv_send_GET_TLS
[ RUN      ] doh_recv_send_POST_TLS
[       OK ] doh_recv_send_POST_TLS
[ RUN      ] doh_recv_send_GET_quota
[       OK ] doh_recv_send_GET_quota
[ RUN      ] doh_recv_send_POST_quota
[       OK ] doh_recv_send_POST_quota
[ RUN      ] doh_recv_send_GET_TLS_quota
[       OK ] doh_recv_send_GET_TLS_quota
[ RUN      ] doh_recv_send_POST_TLS_quota
[       OK ] doh_recv_send_POST_TLS_quota
[ RUN      ] doh_recv_half_send_GET
[       OK ] doh_recv_half_send_GET
[ RUN      ] doh_recv_half_send_POST
[       OK ] doh_recv_half_send_POST
[ RUN      ] doh_recv_half_send_GET_TLS
[       OK ] doh_recv_half_send_GET_TLS
[ RUN      ] doh_recv_half_send_POST_TLS
FAIL doh_test (exit status: 255)
```
