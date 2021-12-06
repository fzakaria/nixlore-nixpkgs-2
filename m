From: "nigelgbanks" <nigelgbanks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.vadimcn.vscode-lldb: Error `failed to get reply to handshake packet` on `x86_64-darwin`
Date: Mon, 06 Dec 2021 09:20:25 +0000
Message-ID: <148946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148946
X-GitHub-Login: nigelgbanks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On `x86_64-darwin` the VS Code plugin `vscode-extensions.vadimcn.vscode-lldb` fails to connect to the debugger after starting. With the message `failed to get reply to handshake packet`.

If I install VSCode **and** the plugin manually it works as expected. That being said others **not** using `nixpkgs` have encountered [this issue](https://github.com/vadimcn/vscode-lldb/issues/323) as well.  I've put some [effort](https://github.com/vadimcn/vscode-lldb/issues/323#issuecomment-985565648) into debugging the issue though not much luck.

### Steps To Reproduce

I've attached a minimal reproducible example project that uses flakes.

[Issue.zip](https://github.com/NixOS/nixpkgs/files/7659537/Issue.zip)

1. On `x86_64-darwin` machine.
2. Ensure VS Code is uninstalled
     - Remove the application via Nix if installed by Nix or manually from the `/Applications` folder.
     - `rm -fr $HOME/Library/Application\ Support/Code/`
     - `rm -rf $HOME/.vscode`
2. Change into the directory of the unpacked zip file.
3. Run `nix develop`.
4. Once in the shell use `code .` to open visual studio code.
5. Put a breakpoint in `src/main.rc`
6. Launch the debugger.
7. Observe the error.

### Expected behavior

The debugger attaches to the process and stops on the set breakpoint.

### Screenshots

https://user-images.githubusercontent.com/487373/144813378-e73ae4b0-cbd1-458f-b93d-58ea0373af21.png

The following is the log output of `codelldb`.
```
Running `cargo build --bin=youtube-dl-subscriptions --package=youtube-dl-subscriptions --message-format=json`...
    Finished dev [unoptimized + debuginfo] target(s) in 1.33s
Raw artifacts:
{
  fileName: '/Users/nbanks/Projects/youtube-dl-subscriptions/target/debug/youtube-dl-subscriptions',
  name: 'youtube-dl-subscriptions',
  kind: 'bin'
}
Filtered artifacts: 
{
  fileName: '/Users/nbanks/Projects/youtube-dl-subscriptions/target/debug/youtube-dl-subscriptions',
  name: 'youtube-dl-subscriptions',
  kind: 'bin'
}
configuration: {
  type: 'lldb',
  request: 'launch',
  name: "Debug executable 'youtube-dl-subscriptions'",
  args: [],
  cwd: '${workspaceFolder}',
  __configurationTarget: 5,
  relativePathBase: '/Users/nbanks/Projects/youtube-dl-subscriptions',
  program: '/Users/nbanks/Projects/youtube-dl-subscriptions/target/debug/youtube-dl-subscriptions',
  sourceLanguages: [ 'rust' ]
}
liblldb: /Users/nbanks/.vscode/extensions/vadimcn.vscode-lldb/lldb/lib/liblldb.dylib
environment: {}
params: {
  evaluateForHovers: true,
  commandCompletions: true,
  sourceLanguages: [ 'rust' ]
}
Listening on port 56932
[2021-12-06T08:27:59.692Z DEBUG codelldb] New debug session
INFO(Python) 08:28:00 formatters: Initializing
INFO(Python) 08:28:00 formatters.rust: Initializing
[2021-12-06T08:28:00.526Z DEBUG codelldb::dap_codec] --> {"command":"initialize","arguments":{"clientID":"vscode","clientName":"Visual Studio Code","adapterID":"lldb","pathFormat":"path","linesStartAt1":true,"columnsStartAt1":true,"supportsVariableType":true,"supportsVariablePaging":true,"supportsRunInTerminalRequest":true,"locale":"en-gb","supportsProgressReporting":true,"supportsInvalidatedEvent":true,"supportsMemoryReferences":true},"type":"request","seq":1}
[2021-12-06T08:28:00.550Z DEBUG codelldb::dap_codec] <-- {"type":"response","request_seq":1,"success":true,"command":"initialize","body":{"exceptionBreakpointFilters":[{"default":true,"filter":"rust_panic","label":"Rust: on panic"}],"supportTerminateDebuggee":true,"supportsCancelRequest":true,"supportsCompletionsRequest":true,"supportsConditionalBreakpoints":true,"supportsConfigurationDoneRequest":true,"supportsDataBreakpoints":true,"supportsDelayedStackTraceLoading":true,"supportsEvaluateForHovers":true,"supportsFunctionBreakpoints":true,"supportsGotoTargetsRequest":true,"supportsHitConditionalBreakpoints":true,"supportsLogPoints":true,"supportsReadMemoryRequest":true,"supportsRestartFrame":true,"supportsSetVariable":true}}
[2021-12-06T08:28:00.567Z DEBUG codelldb::dap_codec] --> {"command":"launch","arguments":{"type":"lldb","request":"launch","name":"Debug executable 'youtube-dl-subscriptions'","args":[],"cwd":"/Users/nbanks/Projects/youtube-dl-subscriptions","__configurationTarget":5,"relativePathBase":"/Users/nbanks/Projects/youtube-dl-subscriptions","program":"/Users/nbanks/Projects/youtube-dl-subscriptions/target/debug/youtube-dl-subscriptions","sourceLanguages":["rust"],"_adapterSettings":{"displayFormat":"auto","showDisassembly":"auto","dereferencePointers":true,"suppressMissingSourceFiles":true,"evaluationTimeout":5,"consoleMode":"commands","sourceLanguages":null,"terminalPromptClear":null,"evaluateForHovers":true,"commandCompletions":true,"reproducer":false},"__sessionId":"c9e5ae41-7ea5-4911-a380-59571dfd7dd7"},"type":"request","seq":2}
[2021-12-06T08:28:00.568Z DEBUG codelldb::dap_codec] <-- {"type":"event","seq":1,"event":"capabilities","body":{"capabilities":{"exceptionBreakpointFilters":[{"default":true,"filter":"rust_panic","label":"Rust: on panic"}],"supportTerminateDebuggee":true,"supportsCancelRequest":true,"supportsCompletionsRequest":true,"supportsConditionalBreakpoints":true,"supportsConfigurationDoneRequest":true,"supportsDataBreakpoints":true,"supportsDelayedStackTraceLoading":true,"supportsEvaluateForHovers":true,"supportsFunctionBreakpoints":true,"supportsGotoTargetsRequest":true,"supportsHitConditionalBreakpoints":true,"supportsLogPoints":true,"supportsReadMemoryRequest":true,"supportsRestartFrame":true,"supportsSetVariable":true}}}
[2021-12-06T08:28:01.621Z DEBUG codelldb::dap_codec] <-- {"type":"event","seq":2,"event":"initialized"}
[2021-12-06T08:28:01.622Z DEBUG codelldb::debug_session] Debug event: 0x6000022f8358 Event: broadcaster = 0x7fc78c13c420 (lldb.target), type = 0x00000002 (modules-loaded), data = {youtube-dl-subscriptions}
[2021-12-06T08:28:01.626Z DEBUG codelldb::dap_codec] --> {"command":"setFunctionBreakpoints","arguments":{"breakpoints":[]},"type":"request","seq":3}
[2021-12-06T08:28:01.626Z DEBUG codelldb::dap_codec] <-- {"type":"event","seq":3,"event":"module","body":{"module":{"addressRange":"FFFFFFFFFFFFFFFF","id":"FFFFFFFFFFFFFFFF","name":"youtube-dl-subscriptions","path":"/Users/nbanks/Projects/youtube-dl-subscriptions/target/debug/youtube-dl-subscriptions","symbolFilePath":"/Users/nbanks/Projects/youtube-dl-subscriptions/target/debug/youtube-dl-subscriptions","symbolStatus":"Symbols loaded."},"reason":"new"}}
[2021-12-06T08:28:01.627Z DEBUG codelldb::dap_codec] <-- {"type":"response","request_seq":3,"success":true,"command":"setFunctionBreakpoints","body":{"breakpoints":[]}}
[2021-12-06T08:28:01.628Z DEBUG codelldb::dap_codec] <-- {"type":"request","seq":4,"command":"runInTerminal","arguments":{"args":["/nix/store/84zay225zfzqv4gl1dabhwp72775ff70-vscode-extension-vadimcn-vscode-lldb-1.6.8/share/vscode/extensions/vadimcn.vscode-lldb/adapter/.codelldb-wrapped","terminal-agent","--port=56934"],"cwd":"","kind":"integrated","title":"Debug executable 'youtube-dl-subscriptions'"}}
[2021-12-06T08:28:01.635Z DEBUG codelldb::dap_codec] --> {"command":"setDataBreakpoints","arguments":{"breakpoints":[]},"type":"request","seq":4}
[2021-12-06T08:28:01.636Z DEBUG codelldb::dap_codec] <-- {"type":"response","request_seq":4,"success":true,"command":"setDataBreakpoints","body":{"breakpoints":[]}}
[2021-12-06T08:28:01.780Z DEBUG codelldb::dap_codec] --> {"command":"setExceptionBreakpoints","arguments":{"filters":["rust_panic"]},"type":"request","seq":5}
[2021-12-06T08:28:03.982Z DEBUG codelldb::dap_codec] --> {"type":"response","seq":6,"command":"runInTerminal","request_seq":4,"success":true,"body":{"shellProcessId":11713}}
[2021-12-06T08:28:04.418Z DEBUG codelldb::debug_session] Debug event: 0x6000022e9258 Event: broadcaster = 0x7fc78c13c420 (lldb.target), type = 0x00000001 (breakpoint-changed), data = {}
[2021-12-06T08:28:04.418Z DEBUG codelldb::dap_codec] <-- {"type":"response","request_seq":5,"success":true,"command":"setExceptionBreakpoints"}
[2021-12-06T08:28:04.421Z DEBUG codelldb::dap_codec] --> {"command":"configurationDone","type":"request","seq":7}
[2021-12-06T08:28:04.424Z DEBUG codelldb::dap_codec] <-- {"type":"event","seq":5,"event":"output","body":{"output":"Launching: /Users/nbanks/Projects/youtube-dl-subscriptions/target/debug/youtube-dl-subscriptions\n"}}
[2021-12-06T08:28:05.116Z ERROR codelldb::debug_session] failed to get reply to handshake packet
[2021-12-06T08:28:05.116Z DEBUG codelldb::dap_codec] <-- {"type":"response","request_seq":2,"success":false,"command":"","message":"failed to get reply to handshake packet","show_user":true}
[2021-12-06T08:28:05.116Z DEBUG codelldb::dap_codec] <-- {"type":"response","request_seq":7,"success":true,"command":"configurationDone"}
[2021-12-06T08:28:05.302Z DEBUG codelldb::dap_codec] --> {"command":"disconnect","arguments":{"restart":false},"type":"request","seq":8}
[2021-12-06T08:28:05.313Z DEBUG codelldb::dap_codec] <-- {"type":"response","request_seq":8,"success":true,"command":"disconnect"}
[2021-12-06T08:28:05.627Z DEBUG codelldb::dap_session] Client has disconnected
[2021-12-06T08:28:05.634Z DEBUG codelldb::debug_session] End of the requests stream
[2021-12-06T08:28:05.634Z DEBUG codelldb::debug_session] DebugSession::drop()
[2021-12-06T08:28:05.636Z DEBUG codelldb] Session has ended
[2021-12-06T08:28:05.647Z DEBUG codelldb] Exiting
Debug adapter exit code=0, signal=null.
```
### Additional context

Attempts to resolve the issues and others who are experiencing it in different context is [here](https://github.com/vadimcn/vscode-lldb/issues/323).

### Notify maintainers

@oxalica

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-22.05pre334535.9f25a8ac3a9"`
 - nixpkgs: `/etc/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
   - vscode-extensions.vadimcn.vscode-lldb
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148946
