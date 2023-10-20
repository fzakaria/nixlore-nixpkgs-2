From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.prefect: init at 2.14.13
Date: Fri, 20 Oct 2023 04:57:56 +0000
Message-ID: <260496.c1772082578@nixpkgs.nixlore.dev>
In-Reply-To: <260496@nixpkgs.nixlore.dev>
References: <260496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260496#issuecomment-1772082578
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff - could you advise on what I have missed below? I was able to fix some of the tests, but many are still failing on these "fixture" errors.

```
...
_ ERROR at setup of TestLinkStateToResult.test_link_state_to_result_with_untrackables[-5] _
[gw5] darwin -- Python 3.10.12 /nix/store/zmk12p33784bpcan0nfnji3agxy2z8wg-python3-3.10.12/bin/python3.10
file /private/tmp/nix-build-python3.10-prefect-2.13.5.drv-0/prefect-2.13.5/tests/test_engine.py, line 1999
      @pytest.mark.parametrize(
          "test_input", [True, False, -5, 0, 1, 256, ..., None, NotImplemented]
      )
      async def test_link_state_to_result_with_untrackables(
          self, test_input, get_flow_run_context, state
      ):
          with await get_flow_run_context() as ctx:
              link_state_to_result(state=state, result=test_input)
              assert ctx.task_run_results == {}
file /private/tmp/nix-build-python3.10-prefect-2.13.5.drv-0/prefect-2.13.5/tests/test_engine.py, line 110
  @pytest.fixture
  async def get_flow_run_context(prefect_client, result_factory, local_filesystem):
      partial_ctx = PartialModel(FlowRunContext)

      @flow
      def foo():
E       fixture 'prefect_client' not found
>       available fixtures: anyio_backend, anyio_backend_name, anyio_backend_options, benchmark, benchmark_weave, cache, capfd, capfdbinary, caplog, capsys, capsysbinary, cov, doctest_namespace, event_loop, get_flow_run_context, insert_assert, insert_assert_add_to_builtins, insert_assert_maybe_fail, insert_assert_session, monkeypatch, no_cover, parameterized_flow, patch_manifest_load, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, respx_mock, result_factory, state, testrun_uid, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory, worker_id
>       use 'pytest --fixtures [testpath]' for help on them.
...
```

Similarly, I see other tests failing on ` fixture 'session' not found`
