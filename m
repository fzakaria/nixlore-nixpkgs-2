From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awscli2 build fails on nixpkgs-unstable on Darwin
Date: Thu, 24 Jun 2021 05:10:03 +0000
Message-ID: <127982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127982
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`awscli2` build fails on Darwin during test phase.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-build -A awscli2

**Expected behavior**

It builds.

**Additional context**

Test failures
```
======================================================================
FAIL: test_download_sync_using_crt_client (tests.functional.s3.test_sync_command.TestSyncWithCRTClient)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/functional/s3/test_sync_command.py", line 382, in test_download_sync_using_crt_client
    self.run_command(cmdline)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/functional/s3/__init__.py", line 327, in run_command
    result = self.cli_runner.run(cmdline)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/__init__.py", line 46, in run
    runner_result = self._do_run(cmdline)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/__init__.py", line 77, in _do_run
    self._session_stubber.assert_no_remaining_responses()
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/__init__.py", line 107, in assert_no_remaining_responses
    raise AssertionError(
AssertionError: The following queued responses are remaining: deque([<tests.HTTPResponse object at 0x191e5f940>])
-------------------- >> begin captured logging << --------------------
awscli.plugin: DEBUG: Importing plugin __builtin__: awscli.handlers
awscli.plugin: DEBUG: Initializing plugin __builtin__: <module 'awscli.handlers' from '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/handlers.py'>
awscli.plugin: DEBUG: cli_legacy_plugin_path not defined in plugin section. Not importing additional plugins.
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_s3 at 0x10a14b9d0>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_ddb at 0x10aa98430>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <bound method BasicCommand.add_command of <class 'awscli.customizations.configure.configure.ConfigureCommand'>>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function change_name at 0x10aa89dc0>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function change_name at 0x10aa98310>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function alias_opsworks_cm at 0x10aad4a60>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_history_commands at 0x109df9c10>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <bound method BasicCommand.add_command of <class 'awscli.customizations.devcommands.CLIDevCommand'>>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_waiters at 0x10a2460d0>
botocore.loaders: DEBUG: Loading JSON file: /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/data/cli.json
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_types at 0x10a456f70>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function no_sign_request at 0x10a469280>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_verify_ssl at 0x10a4691f0>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_cli_read_timeout at 0x10a4693a0>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_cli_connect_timeout at 0x10a469310>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <built-in method update of dict object at 0x191e83700>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function add_timestamp_parser at 0x10a52ed30>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function register_uri_param_handler at 0x10a250430>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function add_binary_formatter at 0x10a334d30>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function no_pager_handler at 0x1095f8160>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function inject_assume_role_provider_cache at 0x109941820>
botocore.utils: DEBUG: IMDS ENDPOINT: http://169.254.169.254/
botocore.hooks: DEBUG: Event session-initialized: calling handler <function attach_history_handler at 0x109df9af0>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function inject_json_file_cache at 0x10994a1f0>
botocore.hooks: DEBUG: Event building-command-table.s3: calling handler <function add_waiters at 0x10a2460d0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.s3.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event building-command-table.s3_sync: calling handler <function register_sync_strategies at 0x109f79dc0>
botocore.hooks: DEBUG: Event building-command-table.s3_sync: calling handler <function add_waiters at 0x10a2460d0>
botocore.hooks: DEBUG: Event building-arg-table.s3_sync: calling handler <bound method BaseSync.add_sync_argument of <awscli.customizations.s3.syncstrategy.sizeonly.SizeOnlySync object at 0x191e77880>>
botocore.hooks: DEBUG: Event building-arg-table.s3_sync: calling handler <bound method BaseSync.add_sync_argument of <awscli.customizations.s3.syncstrategy.exacttimestamps.ExactTimestampsSync object at 0x191e77730>>
botocore.hooks: DEBUG: Event building-arg-table.s3_sync: calling handler <bound method BaseSync.add_sync_argument of <awscli.customizations.s3.syncstrategy.delete.DeleteSync object at 0x191e777c0>>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.paths: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.dryrun: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x191e4ec40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.quiet: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x191e4ec40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.acl: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.follow-symlinks: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x191e4ec40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c-key: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-kms-key-id: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c-copy-source: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c-copy-source-key: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.storage-class: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.grants: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.website-redirect: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-type: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.cache-control: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-disposition: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-encoding: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-language: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.expires: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.source-region: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.only-show-errors: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x191e4ec40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.page-size: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.ignore-glacier-warnings: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x191e4ec40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.force-glacier-transfer: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x191e4ec40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.request-payer: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.metadata: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.copy-props: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x191e4ec40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.metadata-directive: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.size-only: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x191e4ec40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.exact-timestamps: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x191e4ec40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.delete: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1911638e0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x191e4ec40>
botocore.credentials: DEBUG: Looking for credentials via: env
botocore.credentials: INFO: Found credentials in environment variables.
botocore.loaders: DEBUG: Loading JSON file: /nix/store/23q286ryca0cdryn0ly0hnj46vs1k1zb-python3.8-botocore-2.0.0dev112/lib/python3.8/site-packages/botocore/data/endpoints.json
botocore.hooks: DEBUG: Event choose-service-name: calling handler <function handle_service_name_alias at 0x108bf6ee0>
botocore.loaders: DEBUG: Loading JSON file: /nix/store/23q286ryca0cdryn0ly0hnj46vs1k1zb-python3.8-botocore-2.0.0dev112/lib/python3.8/site-packages/botocore/data/s3/2006-03-01/service-2.json
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_post at 0x108acc4c0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_url at 0x108acc280>
botocore.endpoint: DEBUG: Setting s3 timeout as (60, 60)
botocore.hooks: DEBUG: Event choose-service-name: calling handler <function handle_service_name_alias at 0x108bf6ee0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_post at 0x108acc4c0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_url at 0x108acc280>
botocore.endpoint: DEBUG: Setting s3 timeout as (60, 60)
botocore.hooks: DEBUG: Event choose-service-name: calling handler <function handle_service_name_alias at 0x108bf6ee0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_post at 0x108acc4c0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_url at 0x108acc280>
botocore.endpoint: DEBUG: Setting s3 timeout as (60, 60)
awscli.clidriver: DEBUG: Exception caught in main()
Traceback (most recent call last):
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/clidriver.py", line 459, in main
    return command_table[parsed_args.command](remaining, parsed_args)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/commands.py", line 197, in __call__
    return self.subcommand_table[parsed_args.subcommand](remaining,
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/commands.py", line 191, in __call__
    rc = self._run_main(parsed_args, parsed_globals)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/subcommands.py", line 716, in _run_main
    transfer_manager = self._get_transfer_manager(
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/subcommands.py", line 758, in _get_transfer_manager
    return TransferManagerFactory(self._session).create_transfer_manager(
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/factory.py", line 65, in create_transfer_manager
    return self._create_crt_transfer_manager(params, runtime_config)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/factory.py", line 80, in _create_crt_transfer_manager
    self._create_crt_client(params, runtime_config),
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/factory.py", line 103, in _create_crt_client
    return create_s3_crt_client(**create_crt_client_kwargs)
  File "/nix/store/5dphk19nmslkvb810y2dia05rbsiadjj-python3.8-s3transfer-0.4.2/lib/python3.8/site-packages/s3transfer/crt.py", line 105, in create_s3_crt_client
    event_loop_group = EventLoopGroup(num_threads)
  File "/nix/store/9c9bb5yh9ik9xnxjid8pb7vaa1v1y5lb-python3.8-awscrt-0.11.13/lib/python3.8/site-packages/awscrt/io.py", line 84, in __init__
    self._binding = _awscrt.event_loop_group_new(num_threads, is_pinned, cpu_group, on_shutdown)
RuntimeError: 30 (AWS_ERROR_PRIORITY_QUEUE_EMPTY): Attempt to pop an item from an empty queue.
--------------------- >> end captured logging << ---------------------

======================================================================
FAIL: test_download_sync_with_delete_using_crt_client (tests.functional.s3.test_sync_command.TestSyncWithCRTClient)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/functional/s3/test_sync_command.py", line 423, in test_download_sync_with_delete_using_crt_client
    self.run_command(cmdline)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/functional/s3/__init__.py", line 327, in run_command
    result = self.cli_runner.run(cmdline)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/__init__.py", line 46, in run
    runner_result = self._do_run(cmdline)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/__init__.py", line 77, in _do_run
    self._session_stubber.assert_no_remaining_responses()
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/__init__.py", line 107, in assert_no_remaining_responses
    raise AssertionError(
AssertionError: The following queued responses are remaining: deque([<tests.HTTPResponse object at 0x1923b3cd0>])
-------------------- >> begin captured logging << --------------------
awscli.plugin: DEBUG: Importing plugin __builtin__: awscli.handlers
awscli.plugin: DEBUG: Initializing plugin __builtin__: <module 'awscli.handlers' from '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/handlers.py'>
awscli.plugin: DEBUG: cli_legacy_plugin_path not defined in plugin section. Not importing additional plugins.
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_s3 at 0x10a14b9d0>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_ddb at 0x10aa98430>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <bound method BasicCommand.add_command of <class 'awscli.customizations.configure.configure.ConfigureCommand'>>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function change_name at 0x10aa89dc0>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function change_name at 0x10aa98310>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function alias_opsworks_cm at 0x10aad4a60>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_history_commands at 0x109df9c10>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <bound method BasicCommand.add_command of <class 'awscli.customizations.devcommands.CLIDevCommand'>>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_waiters at 0x10a2460d0>
botocore.loaders: DEBUG: Loading JSON file: /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/data/cli.json
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_types at 0x10a456f70>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function no_sign_request at 0x10a469280>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_verify_ssl at 0x10a4691f0>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_cli_read_timeout at 0x10a4693a0>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_cli_connect_timeout at 0x10a469310>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <built-in method update of dict object at 0x192413f00>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function add_timestamp_parser at 0x10a52ed30>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function register_uri_param_handler at 0x10a250430>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function add_binary_formatter at 0x10a334d30>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function no_pager_handler at 0x1095f8160>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function inject_assume_role_provider_cache at 0x109941820>
botocore.utils: DEBUG: IMDS ENDPOINT: http://169.254.169.254/
botocore.hooks: DEBUG: Event session-initialized: calling handler <function attach_history_handler at 0x109df9af0>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function inject_json_file_cache at 0x10994a1f0>
botocore.hooks: DEBUG: Event building-command-table.s3: calling handler <function add_waiters at 0x10a2460d0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.s3.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event building-command-table.s3_sync: calling handler <function register_sync_strategies at 0x109f79dc0>
botocore.hooks: DEBUG: Event building-command-table.s3_sync: calling handler <function add_waiters at 0x10a2460d0>
botocore.hooks: DEBUG: Event building-arg-table.s3_sync: calling handler <bound method BaseSync.add_sync_argument of <awscli.customizations.s3.syncstrategy.sizeonly.SizeOnlySync object at 0x192447430>>
botocore.hooks: DEBUG: Event building-arg-table.s3_sync: calling handler <bound method BaseSync.add_sync_argument of <awscli.customizations.s3.syncstrategy.exacttimestamps.ExactTimestampsSync object at 0x1924476a0>>
botocore.hooks: DEBUG: Event building-arg-table.s3_sync: calling handler <bound method BaseSync.add_sync_argument of <awscli.customizations.s3.syncstrategy.delete.DeleteSync object at 0x1924475e0>>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.paths: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.dryrun: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192378f40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.quiet: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192378f40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.acl: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.follow-symlinks: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192378f40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c-key: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-kms-key-id: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c-copy-source: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c-copy-source-key: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.storage-class: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.grants: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.website-redirect: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-type: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.cache-control: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-disposition: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-encoding: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-language: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.expires: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.source-region: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.only-show-errors: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192378f40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.page-size: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.ignore-glacier-warnings: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192378f40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.force-glacier-transfer: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192378f40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.request-payer: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.metadata: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.copy-props: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192378f40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.metadata-directive: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.size-only: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192378f40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.exact-timestamps: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192378f40>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.delete: calling handler <awscli.paramfile.URIArgumentHandler object at 0x192447fd0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192378f40>
botocore.credentials: DEBUG: Looking for credentials via: env
botocore.credentials: INFO: Found credentials in environment variables.
botocore.loaders: DEBUG: Loading JSON file: /nix/store/23q286ryca0cdryn0ly0hnj46vs1k1zb-python3.8-botocore-2.0.0dev112/lib/python3.8/site-packages/botocore/data/endpoints.json
botocore.hooks: DEBUG: Event choose-service-name: calling handler <function handle_service_name_alias at 0x108bf6ee0>
botocore.loaders: DEBUG: Loading JSON file: /nix/store/23q286ryca0cdryn0ly0hnj46vs1k1zb-python3.8-botocore-2.0.0dev112/lib/python3.8/site-packages/botocore/data/s3/2006-03-01/service-2.json
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_post at 0x108acc4c0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_url at 0x108acc280>
botocore.endpoint: DEBUG: Setting s3 timeout as (60, 60)
botocore.hooks: DEBUG: Event choose-service-name: calling handler <function handle_service_name_alias at 0x108bf6ee0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_post at 0x108acc4c0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_url at 0x108acc280>
botocore.endpoint: DEBUG: Setting s3 timeout as (60, 60)
botocore.hooks: DEBUG: Event choose-service-name: calling handler <function handle_service_name_alias at 0x108bf6ee0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_post at 0x108acc4c0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_url at 0x108acc280>
botocore.endpoint: DEBUG: Setting s3 timeout as (60, 60)
awscli.clidriver: DEBUG: Exception caught in main()
Traceback (most recent call last):
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/clidriver.py", line 459, in main
    return command_table[parsed_args.command](remaining, parsed_args)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/commands.py", line 197, in __call__
    return self.subcommand_table[parsed_args.subcommand](remaining,
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/commands.py", line 191, in __call__
    rc = self._run_main(parsed_args, parsed_globals)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/subcommands.py", line 716, in _run_main
    transfer_manager = self._get_transfer_manager(
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/subcommands.py", line 758, in _get_transfer_manager
    return TransferManagerFactory(self._session).create_transfer_manager(
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/factory.py", line 65, in create_transfer_manager
    return self._create_crt_transfer_manager(params, runtime_config)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/factory.py", line 80, in _create_crt_transfer_manager
    self._create_crt_client(params, runtime_config),
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/factory.py", line 103, in _create_crt_client
    return create_s3_crt_client(**create_crt_client_kwargs)
  File "/nix/store/5dphk19nmslkvb810y2dia05rbsiadjj-python3.8-s3transfer-0.4.2/lib/python3.8/site-packages/s3transfer/crt.py", line 105, in create_s3_crt_client
    event_loop_group = EventLoopGroup(num_threads)
  File "/nix/store/9c9bb5yh9ik9xnxjid8pb7vaa1v1y5lb-python3.8-awscrt-0.11.13/lib/python3.8/site-packages/awscrt/io.py", line 84, in __init__
    self._binding = _awscrt.event_loop_group_new(num_threads, is_pinned, cpu_group, on_shutdown)
RuntimeError: 30 (AWS_ERROR_PRIORITY_QUEUE_EMPTY): Attempt to pop an item from an empty queue.
--------------------- >> end captured logging << ---------------------

======================================================================
FAIL: test_upload_sync_using_crt_client (tests.functional.s3.test_sync_command.TestSyncWithCRTClient)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/functional/s3/test_sync_command.py", line 366, in test_upload_sync_using_crt_client
    self.run_command(cmdline)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/functional/s3/__init__.py", line 327, in run_command
    result = self.cli_runner.run(cmdline)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/__init__.py", line 46, in run
    runner_result = self._do_run(cmdline)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/__init__.py", line 77, in _do_run
    self._session_stubber.assert_no_remaining_responses()
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/__init__.py", line 107, in assert_no_remaining_responses
    raise AssertionError(
AssertionError: The following queued responses are remaining: deque([<tests.HTTPResponse object at 0x1928ca850>])
-------------------- >> begin captured logging << --------------------
awscli.plugin: DEBUG: Importing plugin __builtin__: awscli.handlers
awscli.plugin: DEBUG: Initializing plugin __builtin__: <module 'awscli.handlers' from '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/handlers.py'>
awscli.plugin: DEBUG: cli_legacy_plugin_path not defined in plugin section. Not importing additional plugins.
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_s3 at 0x10a14b9d0>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_ddb at 0x10aa98430>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <bound method BasicCommand.add_command of <class 'awscli.customizations.configure.configure.ConfigureCommand'>>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function change_name at 0x10aa89dc0>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function change_name at 0x10aa98310>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function alias_opsworks_cm at 0x10aad4a60>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_history_commands at 0x109df9c10>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <bound method BasicCommand.add_command of <class 'awscli.customizations.devcommands.CLIDevCommand'>>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_waiters at 0x10a2460d0>
botocore.loaders: DEBUG: Loading JSON file: /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/data/cli.json
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_types at 0x10a456f70>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function no_sign_request at 0x10a469280>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_verify_ssl at 0x10a4691f0>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_cli_read_timeout at 0x10a4693a0>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_cli_connect_timeout at 0x10a469310>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <built-in method update of dict object at 0x192939a00>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function add_timestamp_parser at 0x10a52ed30>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function register_uri_param_handler at 0x10a250430>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function add_binary_formatter at 0x10a334d30>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function no_pager_handler at 0x1095f8160>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function inject_assume_role_provider_cache at 0x109941820>
botocore.utils: DEBUG: IMDS ENDPOINT: http://169.254.169.254/
botocore.hooks: DEBUG: Event session-initialized: calling handler <function attach_history_handler at 0x109df9af0>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function inject_json_file_cache at 0x10994a1f0>
botocore.hooks: DEBUG: Event building-command-table.s3: calling handler <function add_waiters at 0x10a2460d0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.s3.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event building-command-table.s3_sync: calling handler <function register_sync_strategies at 0x109f79dc0>
botocore.hooks: DEBUG: Event building-command-table.s3_sync: calling handler <function add_waiters at 0x10a2460d0>
botocore.hooks: DEBUG: Event building-arg-table.s3_sync: calling handler <bound method BaseSync.add_sync_argument of <awscli.customizations.s3.syncstrategy.sizeonly.SizeOnlySync object at 0x1929626a0>>
botocore.hooks: DEBUG: Event building-arg-table.s3_sync: calling handler <bound method BaseSync.add_sync_argument of <awscli.customizations.s3.syncstrategy.exacttimestamps.ExactTimestampsSync object at 0x1929620a0>>
botocore.hooks: DEBUG: Event building-arg-table.s3_sync: calling handler <bound method BaseSync.add_sync_argument of <awscli.customizations.s3.syncstrategy.delete.DeleteSync object at 0x1929622e0>>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.paths: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.dryrun: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x1928e6b80>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.quiet: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x1928e6b80>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.acl: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.follow-symlinks: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x1928e6b80>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c-key: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-kms-key-id: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c-copy-source: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c-copy-source-key: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.storage-class: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.grants: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.website-redirect: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-type: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.cache-control: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-disposition: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-encoding: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-language: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.expires: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.source-region: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.only-show-errors: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x1928e6b80>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.page-size: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.ignore-glacier-warnings: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x1928e6b80>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.force-glacier-transfer: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x1928e6b80>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.request-payer: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.metadata: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.copy-props: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x1928e6b80>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.metadata-directive: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.size-only: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x1928e6b80>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.exact-timestamps: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x1928e6b80>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.delete: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1915a1b20>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x1928e6b80>
botocore.credentials: DEBUG: Looking for credentials via: env
botocore.credentials: INFO: Found credentials in environment variables.
botocore.loaders: DEBUG: Loading JSON file: /nix/store/23q286ryca0cdryn0ly0hnj46vs1k1zb-python3.8-botocore-2.0.0dev112/lib/python3.8/site-packages/botocore/data/endpoints.json
botocore.hooks: DEBUG: Event choose-service-name: calling handler <function handle_service_name_alias at 0x108bf6ee0>
botocore.loaders: DEBUG: Loading JSON file: /nix/store/23q286ryca0cdryn0ly0hnj46vs1k1zb-python3.8-botocore-2.0.0dev112/lib/python3.8/site-packages/botocore/data/s3/2006-03-01/service-2.json
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_post at 0x108acc4c0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_url at 0x108acc280>
botocore.endpoint: DEBUG: Setting s3 timeout as (60, 60)
botocore.hooks: DEBUG: Event choose-service-name: calling handler <function handle_service_name_alias at 0x108bf6ee0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_post at 0x108acc4c0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_url at 0x108acc280>
botocore.endpoint: DEBUG: Setting s3 timeout as (60, 60)
botocore.hooks: DEBUG: Event choose-service-name: calling handler <function handle_service_name_alias at 0x108bf6ee0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_post at 0x108acc4c0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_url at 0x108acc280>
botocore.endpoint: DEBUG: Setting s3 timeout as (60, 60)
awscli.clidriver: DEBUG: Exception caught in main()
Traceback (most recent call last):
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/clidriver.py", line 459, in main
    return command_table[parsed_args.command](remaining, parsed_args)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/commands.py", line 197, in __call__
    return self.subcommand_table[parsed_args.subcommand](remaining,
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/commands.py", line 191, in __call__
    rc = self._run_main(parsed_args, parsed_globals)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/subcommands.py", line 716, in _run_main
    transfer_manager = self._get_transfer_manager(
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/subcommands.py", line 758, in _get_transfer_manager
    return TransferManagerFactory(self._session).create_transfer_manager(
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/factory.py", line 65, in create_transfer_manager
    return self._create_crt_transfer_manager(params, runtime_config)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/factory.py", line 80, in _create_crt_transfer_manager
    self._create_crt_client(params, runtime_config),
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/factory.py", line 103, in _create_crt_client
    return create_s3_crt_client(**create_crt_client_kwargs)
  File "/nix/store/5dphk19nmslkvb810y2dia05rbsiadjj-python3.8-s3transfer-0.4.2/lib/python3.8/site-packages/s3transfer/crt.py", line 105, in create_s3_crt_client
    event_loop_group = EventLoopGroup(num_threads)
  File "/nix/store/9c9bb5yh9ik9xnxjid8pb7vaa1v1y5lb-python3.8-awscrt-0.11.13/lib/python3.8/site-packages/awscrt/io.py", line 84, in __init__
    self._binding = _awscrt.event_loop_group_new(num_threads, is_pinned, cpu_group, on_shutdown)
RuntimeError: 30 (AWS_ERROR_PRIORITY_QUEUE_EMPTY): Attempt to pop an item from an empty queue.
--------------------- >> end captured logging << ---------------------

======================================================================
FAIL: test_upload_sync_with_delete_using_crt_client (tests.functional.s3.test_sync_command.TestSyncWithCRTClient)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/functional/s3/test_sync_command.py", line 399, in test_upload_sync_with_delete_using_crt_client
    self.run_command(cmdline)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/functional/s3/__init__.py", line 327, in run_command
    result = self.cli_runner.run(cmdline)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/__init__.py", line 46, in run
    runner_result = self._do_run(cmdline)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/__init__.py", line 77, in _do_run
    self._session_stubber.assert_no_remaining_responses()
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/tests/__init__.py", line 107, in assert_no_remaining_responses
    raise AssertionError(
AssertionError: The following queued responses are remaining: deque([<tests.HTTPResponse object at 0x192e09160>])
-------------------- >> begin captured logging << --------------------
awscli.plugin: DEBUG: Importing plugin __builtin__: awscli.handlers
awscli.plugin: DEBUG: Initializing plugin __builtin__: <module 'awscli.handlers' from '/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/handlers.py'>
awscli.plugin: DEBUG: cli_legacy_plugin_path not defined in plugin section. Not importing additional plugins.
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_s3 at 0x10a14b9d0>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_ddb at 0x10aa98430>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <bound method BasicCommand.add_command of <class 'awscli.customizations.configure.configure.ConfigureCommand'>>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function change_name at 0x10aa89dc0>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function change_name at 0x10aa98310>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function alias_opsworks_cm at 0x10aad4a60>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_history_commands at 0x109df9c10>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <bound method BasicCommand.add_command of <class 'awscli.customizations.devcommands.CLIDevCommand'>>
botocore.hooks: DEBUG: Event building-command-table.main: calling handler <function add_waiters at 0x10a2460d0>
botocore.loaders: DEBUG: Loading JSON file: /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/data/cli.json
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_types at 0x10a456f70>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function no_sign_request at 0x10a469280>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_verify_ssl at 0x10a4691f0>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_cli_read_timeout at 0x10a4693a0>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <function resolve_cli_connect_timeout at 0x10a469310>
botocore.hooks: DEBUG: Event top-level-args-parsed: calling handler <built-in method update of dict object at 0x192e2aa40>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function add_timestamp_parser at 0x10a52ed30>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function register_uri_param_handler at 0x10a250430>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function add_binary_formatter at 0x10a334d30>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function no_pager_handler at 0x1095f8160>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function inject_assume_role_provider_cache at 0x109941820>
botocore.utils: DEBUG: IMDS ENDPOINT: http://169.254.169.254/
botocore.hooks: DEBUG: Event session-initialized: calling handler <function attach_history_handler at 0x109df9af0>
botocore.hooks: DEBUG: Event session-initialized: calling handler <function inject_json_file_cache at 0x10994a1f0>
botocore.hooks: DEBUG: Event building-command-table.s3: calling handler <function add_waiters at 0x10a2460d0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.s3.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event building-command-table.s3_sync: calling handler <function register_sync_strategies at 0x109f79dc0>
botocore.hooks: DEBUG: Event building-command-table.s3_sync: calling handler <function add_waiters at 0x10a2460d0>
botocore.hooks: DEBUG: Event building-arg-table.s3_sync: calling handler <bound method BaseSync.add_sync_argument of <awscli.customizations.s3.syncstrategy.sizeonly.SizeOnlySync object at 0x192e6efd0>>
botocore.hooks: DEBUG: Event building-arg-table.s3_sync: calling handler <bound method BaseSync.add_sync_argument of <awscli.customizations.s3.syncstrategy.exacttimestamps.ExactTimestampsSync object at 0x192e6b0d0>>
botocore.hooks: DEBUG: Event building-arg-table.s3_sync: calling handler <bound method BaseSync.add_sync_argument of <awscli.customizations.s3.syncstrategy.delete.DeleteSync object at 0x192e6b160>>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.paths: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.dryrun: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192e40e20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.quiet: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192e40e20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.acl: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.follow-symlinks: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192e40e20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c-key: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-kms-key-id: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c-copy-source: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.sse-c-copy-source-key: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.storage-class: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.grants: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.website-redirect: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-type: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.cache-control: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-disposition: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-encoding: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.content-language: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.expires: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.source-region: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.only-show-errors: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192e40e20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.anonymous: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.page-size: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.ignore-glacier-warnings: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192e40e20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.force-glacier-transfer: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192e40e20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.request-payer: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.metadata: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.copy-props: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192e40e20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.metadata-directive: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.size-only: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192e40e20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.exact-timestamps: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192e40e20>
botocore.hooks: DEBUG: Event load-cli-arg.custom.sync.delete: calling handler <awscli.paramfile.URIArgumentHandler object at 0x1917141f0>
botocore.hooks: DEBUG: Event process-cli-arg.custom.sync: calling handler <awscli.argprocess.ParamShorthandParser object at 0x192e40e20>
botocore.credentials: DEBUG: Looking for credentials via: env
botocore.credentials: INFO: Found credentials in environment variables.
botocore.loaders: DEBUG: Loading JSON file: /nix/store/23q286ryca0cdryn0ly0hnj46vs1k1zb-python3.8-botocore-2.0.0dev112/lib/python3.8/site-packages/botocore/data/endpoints.json
botocore.hooks: DEBUG: Event choose-service-name: calling handler <function handle_service_name_alias at 0x108bf6ee0>
botocore.loaders: DEBUG: Loading JSON file: /nix/store/23q286ryca0cdryn0ly0hnj46vs1k1zb-python3.8-botocore-2.0.0dev112/lib/python3.8/site-packages/botocore/data/s3/2006-03-01/service-2.json
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_post at 0x108acc4c0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_url at 0x108acc280>
botocore.endpoint: DEBUG: Setting s3 timeout as (60, 60)
botocore.hooks: DEBUG: Event choose-service-name: calling handler <function handle_service_name_alias at 0x108bf6ee0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_post at 0x108acc4c0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_url at 0x108acc280>
botocore.endpoint: DEBUG: Setting s3 timeout as (60, 60)
botocore.hooks: DEBUG: Event choose-service-name: calling handler <function handle_service_name_alias at 0x108bf6ee0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_post at 0x108acc4c0>
botocore.hooks: DEBUG: Event creating-client-class.s3: calling handler <function add_generate_presigned_url at 0x108acc280>
botocore.endpoint: DEBUG: Setting s3 timeout as (60, 60)
awscli.clidriver: DEBUG: Exception caught in main()
Traceback (most recent call last):
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/clidriver.py", line 459, in main
    return command_table[parsed_args.command](remaining, parsed_args)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/commands.py", line 197, in __call__
    return self.subcommand_table[parsed_args.subcommand](remaining,
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/commands.py", line 191, in __call__
    rc = self._run_main(parsed_args, parsed_globals)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/subcommands.py", line 716, in _run_main
    transfer_manager = self._get_transfer_manager(
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/subcommands.py", line 758, in _get_transfer_manager
    return TransferManagerFactory(self._session).create_transfer_manager(
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/factory.py", line 65, in create_transfer_manager
    return self._create_crt_transfer_manager(params, runtime_config)
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/factory.py", line 80, in _create_crt_transfer_manager
    self._create_crt_client(params, runtime_config),
  File "/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-awscli2-2.2.4.drv-0/source/awscli/customizations/s3/factory.py", line 103, in _create_crt_client
    return create_s3_crt_client(**create_crt_client_kwargs)
  File "/nix/store/5dphk19nmslkvb810y2dia05rbsiadjj-python3.8-s3transfer-0.4.2/lib/python3.8/site-packages/s3transfer/crt.py", line 105, in create_s3_crt_client
    event_loop_group = EventLoopGroup(num_threads)
  File "/nix/store/9c9bb5yh9ik9xnxjid8pb7vaa1v1y5lb-python3.8-awscrt-0.11.13/lib/python3.8/site-packages/awscrt/io.py", line 84, in __init__
    self._binding = _awscrt.event_loop_group_new(num_threads, is_pinned, cpu_group, on_shutdown)
RuntimeError: 30 (AWS_ERROR_PRIORITY_QUEUE_EMPTY): Attempt to pop an item from an empty queue.
```
**Notify maintainers**

@bhipple @davegallant

**Metadata**
```yaml
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.4.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(abutler): `"home-manager, nixpkgs-21.11pre297459.5c7023e5f05"`
 - nixpkgs: `/Users/abutler/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - awscli2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127982
