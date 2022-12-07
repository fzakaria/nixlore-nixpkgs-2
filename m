From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.vadimcn.vscode-lldb: Error `failed to get reply to handshake packet` on `x86_64-darwin`
Date: Wed, 07 Dec 2022 14:52:18 +0000
Message-ID: <148946.c1341081501@nixpkgs.nixlore.dev>
In-Reply-To: <148946@nixpkgs.nixlore.dev>
References: <148946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148946#issuecomment-1341081501
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this issue is still present.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
```
Initial debug configuration: {
  type: 'lldb',
  request: 'launch',
  name: 'Debug',
  cargo: {
    args: [ 'build', '--bin=play00', '--package=play00' ],
    filter: { name: 'play00', kind: 'bin' }
  },
  args: [],
  cwd: '${workspaceFolder}',
  __configurationTarget: 6
}
Raw artifacts:
{
  fileName: '/Users/anton/Workspace/tutorials/play00/target/debug/play00',
  name: 'play00',
  kind: 'bin'
}
Filtered artifacts: 
{
  fileName: '/Users/anton/Workspace/tutorials/play00/target/debug/play00',
  name: 'play00',
  kind: 'bin'
}
Resolved debug configuration: {
  type: 'lldb',
  request: 'launch',
  name: 'Debug',
  args: [],
  cwd: '${workspaceFolder}',
  __configurationTarget: 6,
  relativePathBase: '/Users/anton/Workspace/tutorials/play00',
  program: '/Users/anton/Workspace/tutorials/play00/target/debug/play00',
  sourceLanguages: [ 'rust' ],
  _adapterSettings: {
    displayFormat: 'auto',
    showDisassembly: 'auto',
    dereferencePointers: true,
    suppressMissingSourceFiles: true,
    evaluationTimeout: 5,
    consoleMode: 'commands',
    sourceLanguages: null,
    terminalPromptClear: null,
    evaluateForHovers: true,
    commandCompletions: true,
    reproducer: false
  }
}
liblldb: /Users/anton/.vscode-oss/extensions/vadimcn.vscode-lldb/lldb/lib/liblldb.dylib
environment: {}
params: {
  evaluateForHovers: true,
  commandCompletions: true,
  sourceLanguages: [ 'rust' ]
}
[2022-12-07T14:33:21.090Z DEBUG codelldb] New debug session
[2022-12-07T14:33:21.148Z ERROR codelldb::debug_session] Initialize Python interpreter: Error:  Fail
    Error Message:
    error: module importing failed: invalid pathname
    
[2022-12-07T14:33:21.148Z DEBUG codelldb::dap_codec] --> {"command":"initialize","arguments":{"clientID":"vscode","clientName":"VSCodium","adapterID":"lldb","pathFormat":"path","linesStartAt1":true,"columnsStartAt1":true,"supportsVariableType":true,"supportsVariablePaging":true,"supportsRunInTerminalRequest":true,"locale":"en-us","supportsProgressReporting":true,"supportsInvalidatedEvent":true,"supportsMemoryReferences":true,"supportsArgsCanBeInterpretedByShell":true},"type":"request","seq":1}
[2022-12-07T14:33:21.148Z DEBUG codelldb::dap_codec] <-- {"seq":1,"type":"response","request_seq":1,"success":true,"command":"initialize","body":{"exceptionBreakpointFilters":[{"default":true,"filter":"rust_panic","label":"Rust: on panic"}],"supportTerminateDebuggee":true,"supportsCancelRequest":true,"supportsCompletionsRequest":true,"supportsConditionalBreakpoints":true,"supportsConfigurationDoneRequest":true,"supportsDataBreakpoints":true,"supportsDelayedStackTraceLoading":true,"supportsEvaluateForHovers":true,"supportsFunctionBreakpoints":true,"supportsGotoTargetsRequest":true,"supportsHitConditionalBreakpoints":true,"supportsLogPoints":true,"supportsReadMemoryRequest":true,"supportsRestartFrame":true,"supportsSetVariable":true,"supportsWriteMemoryRequest":true}}
[2022-12-07T14:33:21.156Z DEBUG codelldb::dap_codec] --> {"command":"launch","arguments":{"type":"lldb","request":"launch","name":"Debug","args":[],"cwd":"/Users/anton/Workspace/tutorials/play00","__configurationTarget":6,"relativePathBase":"/Users/anton/Workspace/tutorials/play00","program":"/Users/anton/Workspace/tutorials/play00/target/debug/play00","sourceLanguages":["rust"],"_adapterSettings":{"displayFormat":"auto","showDisassembly":"auto","dereferencePointers":true,"suppressMissingSourceFiles":true,"evaluationTimeout":5,"consoleMode":"commands","sourceLanguages":null,"terminalPromptClear":null,"evaluateForHovers":true,"commandCompletions":true,"reproducer":false},"__sessionId":"a7952983-e9df-4813-9e46-4cc95feb3b86"},"type":"request","seq":2}
[2022-12-07T14:33:21.157Z DEBUG codelldb::dap_codec] <-- {"seq":2,"type":"event","event":"output","body":{"category":"stderr","output":"Could not initialize Python interpreter - some features will be unavailable (e.g. debug visualizers).\n"}}
[2022-12-07T14:33:21.157Z DEBUG codelldb::dap_codec] <-- {"seq":3,"type":"event","event":"output","body":{"output":"Console is in 'commands' mode, prefix expressions with '?'.\n"}}
[2022-12-07T14:33:21.204Z DEBUG codelldb::dap_codec] <-- {"seq":4,"type":"event","event":"initialized"}
[2022-12-07T14:33:21.204Z DEBUG codelldb::debug_session] Debug event: 0x7fc336f08548 Event: broadcaster = 0x7fc327c9f440 (lldb.target), type = 0x00000002 (modules-loaded), data = {play00}
[2022-12-07T14:33:21.204Z DEBUG codelldb::dap_codec] <-- {"seq":5,"type":"event","event":"module","body":{"module":{"addressRange":"FFFFFFFFFFFFFFFF","id":"FFFFFFFFFFFFFFFF","name":"play00","path":"/Users/anton/Workspace/tutorials/play00/target/debug/play00","symbolFilePath":"/Users/anton/Workspace/tutorials/play00/target/debug/play00","symbolStatus":"Symbols loaded."},"reason":"new"}}
[2022-12-07T14:33:21.204Z DEBUG codelldb::dap_codec] <-- {"seq":6,"type":"request","command":"runInTerminal","arguments":{"args":["/nix/store/7fryvvdiv8m2iqkbjnj8nja579q7fnb7-vscode-extension-vadimcn-vscode-lldb-1.8.1/share/vscode/extensions/vadimcn.vscode-lldb/adapter/.codelldb-wrapped","terminal-agent","--connect=49856"],"cwd":"","kind":"integrated","title":"Debug"}}
[2022-12-07T14:33:21.208Z DEBUG codelldb::dap_codec] --> {"command":"setBreakpoints","arguments":{"source":{"name":"main.rs","path":"/Users/anton/Workspace/tutorials/play00/src/main.rs"},"lines":[8],"breakpoints":[{"line":8}],"sourceModified":false},"type":"request","seq":3}
[2022-12-07T14:33:21.208Z DEBUG codelldb::dap_codec] --> {"command":"setFunctionBreakpoints","arguments":{"breakpoints":[]},"type":"request","seq":4}
[2022-12-07T14:33:21.208Z DEBUG codelldb::dap_codec] --> {"command":"setDataBreakpoints","arguments":{"breakpoints":[]},"type":"request","seq":5}
[2022-12-07T14:33:21.208Z DEBUG codelldb::dap_codec] --> {"command":"setExceptionBreakpoints","arguments":{"filters":["rust_panic"]},"type":"request","seq":6}
[2022-12-07T14:33:21.224Z DEBUG codelldb::debug_session] Debug event: 0x7fc336f1f608 Event: broadcaster = 0x7fc327c9f440 (lldb.target), type = 0x00000001 (breakpoint-changed), data = {}
[2022-12-07T14:33:21.224Z DEBUG codelldb::dap_codec] <-- {"seq":7,"type":"response","request_seq":3,"success":true,"command":"setBreakpoints","body":{"breakpoints":[{"id":1,"line":8,"message":"Resolved locations: 0","verified":true}]}}
[2022-12-07T14:33:21.224Z DEBUG codelldb::dap_codec] <-- {"seq":8,"type":"response","request_seq":4,"success":true,"command":"setFunctionBreakpoints","body":{"breakpoints":[]}}
[2022-12-07T14:33:21.224Z DEBUG codelldb::dap_codec] <-- {"seq":9,"type":"response","request_seq":5,"success":true,"command":"setDataBreakpoints","body":{"breakpoints":[]}}
[2022-12-07T14:33:21.240Z DEBUG codelldb::debug_session] Debug event: 0x7fc34784f428 Event: broadcaster = 0x7fc327c9f440 (lldb.target), type = 0x00000001 (breakpoint-changed), data = {}
[2022-12-07T14:33:21.240Z DEBUG codelldb::dap_codec] <-- {"seq":10,"type":"response","request_seq":6,"success":true,"command":"setExceptionBreakpoints"}
[2022-12-07T14:33:21.350Z DEBUG codelldb::dap_codec] --> {"command":"configurationDone","type":"request","seq":7}
[2022-12-07T14:33:21.350Z DEBUG codelldb::dap_codec] <-- {"seq":11,"type":"response","request_seq":7,"success":true,"command":"configurationDone"}
[2022-12-07T14:33:21.355Z DEBUG codelldb::dap_codec] --> {"command":"threads","type":"request","seq":8}
[2022-12-07T14:33:21.355Z DEBUG codelldb::dap_codec] <-- {"seq":12,"type":"response","request_seq":8,"success":true,"command":"threads","body":{"threads":[]}}
[2022-12-07T14:33:22.672Z DEBUG codelldb::dap_codec] --> {"type":"response","seq":9,"command":"runInTerminal","request_seq":6,"success":true,"body":{"shellProcessId":15045}}
[2022-12-07T14:33:23.246Z DEBUG codelldb::dap_codec] <-- {"seq":13,"type":"event","event":"output","body":{"output":"Launching: /Users/anton/Workspace/tutorials/play00/target/debug/play00\n"}}
[2022-12-07T14:33:23.894Z ERROR codelldb::debug_session] Connection shut down by remote side while waiting for reply to initial handshake packet
[2022-12-07T14:33:23.894Z DEBUG codelldb::dap_codec] <-- {"seq":14,"type":"response","request_seq":2,"success":false,"command":"","message":"Connection shut down by remote side while waiting for reply to initial handshake packet","show_user":true}
[2022-12-07T14:33:23.916Z DEBUG codelldb::dap_codec] --> {"command":"disconnect","arguments":{"restart":false},"type":"request","seq":10}
[2022-12-07T14:33:23.916Z ERROR codelldb::debug_session] Internal debugger error: Sending isconnect packet failed.
[2022-12-07T14:33:23.916Z DEBUG codelldb::dap_codec] <-- {"seq":15,"type":"response","request_seq":10,"success":false,"command":"","message":"Internal debugger error: Sending isconnect packet failed.","show_user":true}
[2022-12-07T14:33:24.403Z DEBUG codelldb::dap_session] Client has disconnected
[2022-12-07T14:33:24.403Z DEBUG codelldb::debug_session] End of the requests stream
[2022-12-07T14:33:24.403Z DEBUG codelldb::debug_session] DebugSession::drop()
[2022-12-07T14:33:24.403Z DEBUG codelldb] End of the debug session
[2022-12-07T14:33:24.414Z DEBUG codelldb] Exiting
Debug adapter exit code=0 (0x0), signal=null.
```
