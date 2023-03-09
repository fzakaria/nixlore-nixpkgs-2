From: "awb99" <awb99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electrum wayland foreign distro broken
Date: Thu, 09 Mar 2023 02:51:20 +0000
Message-ID: <220260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220260
X-GitHub-Login: awb99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I used to run electrum apps from nix in a guix os on wayland display.
Since a few months this approach is broken.
Note that flatpak install works.

when run `codium --verbose`  I get this error:
` ` `
CodeWindow: renderer process gone (reason: crashed, code: 5)
` ` `

This error appears alsoo for signal.

### Steps To Reproduce

` ` `
codium --verbose
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: Cannot load default config file: No such file: (null)
[7356:0308/214611.726086:ERROR:bus.cc(398)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[7356:0308/214611.726136:ERROR:bus.cc(398)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[7356:0308/214611.771797:WARNING:bluez_dbus_manager.cc(248)] Floss manager not present, cannot set Floss enable/disable.
[7387:0308/214611.782390:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[7387:0308/214611.782665:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[7387:0308/214611.782790:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[7387:0308/214611.783282:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[7387:0308/214611.783349:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[7387:0308/214611.783388:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[7387:0308/214611.783534:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[7387:0308/214611.786805:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[7399:0308/214611.821969:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[7399:0308/214611.822228:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[7399:0308/214611.822335:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[7399:0308/214611.822691:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[7399:0308/214611.822842:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[7399:0308/214611.822884:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[7399:0308/214611.822915:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[7399:0308/214611.826401:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[7406:0308/214611.888919:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[7406:0308/214611.890616:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[7406:0308/214611.890733:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[7406:0308/214611.890914:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[7406:0308/214611.891003:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[7406:0308/214611.891026:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[7406:0308/214611.891049:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[7406:0308/214611.893493:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[main 2023-03-09T02:46:11.902Z] [File Watcher (node.js)] Request to start watching: /home/florian/.config/VSCodium/User (excludes: <none>, includes: <all>),/home/florian/.config/VSCodium/User/settings.json (excludes: <none>, includes: <all>)
[7415:0308/214611.911906:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[7415:0308/214611.912052:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[7415:0308/214611.912085:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[7415:0308/214611.912233:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[7415:0308/214611.912262:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[7415:0308/214611.912288:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[7415:0308/214611.912313:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[7415:0308/214611.914146:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[main 2023-03-09T02:46:11.918Z] Starting VS Code
[main 2023-03-09T02:46:11.918Z] from: /nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app
[main 2023-03-09T02:46:11.918Z] args: {
  _: [],
  diff: false,
  merge: false,
  add: false,
  goto: false,
  'new-window': false,
  'reuse-window': false,
  wait: false,
  help: false,
  'list-extensions': false,
  'show-versions': false,
  'pre-release': false,
  version: false,
  verbose: true,
  status: false,
  'prof-startup': false,
  'no-cached-data': false,
  'prof-v8-extensions': false,
  'disable-extensions': false,
  'disable-gpu': false,
  'ms-enable-electron-run-as-node': true,
  telemetry: false,
  debugRenderer: false,
  'enable-smoke-test-driver': false,
  logExtensionHostCommunication: false,
  'skip-release-notes': false,
  'skip-welcome': false,
  'disable-telemetry': false,
  'disable-updates': false,
  'disable-keytar': false,
  'disable-workspace-trust': false,
  'disable-crash-reporter': false,
  'skip-add-to-recently-opened': false,
  'unity-launch': false,
  'open-url': false,
  'file-write': false,
  'file-chmod': false,
  force: false,
  'do-not-sync': false,
  trace: false,
  'force-user-env': false,
  'force-disable-user-env': false,
  'open-devtools': false,
  '__enable-file-policy': false,
  'enable-coi': false,
  'no-proxy-server': false,
  'no-sandbox': false,
  nolazy: false,
  'force-renderer-accessibility': false,
  'ignore-certificate-errors': false,
  'allow-insecure-localhost': false,
  'disable-dev-shm-usage': false,
  'profile-temp': false,
  logsPath: '/home/florian/.config/VSCodium/logs/20230308T214611'
}
[main 2023-03-09T02:46:11.920Z] Resolving machine identifier...
[main 2023-03-09T02:46:11.920Z] Resolved machine identifier: efff152d05c84ba140cbe3b1db6a65480685d5712bc6478411fcfae3b1044c73
[main 2023-03-09T02:46:11.921Z] Main->SharedProcess#connect
[main 2023-03-09T02:46:11.924Z] StorageMainService: creating application storage
[main 2023-03-09T02:46:11.927Z] ElectronURLListener: waiting for window to be ready to handle URLs...
[main 2023-03-09T02:46:11.928Z] lifecycle (main): phase changed (value: 2)
[main 2023-03-09T02:46:11.928Z] windowsManager#open
[7356:0308/214611.928605:ERROR:bus.cc(398)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[7356:0308/214611.928643:ERROR:bus.cc(398)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[7356:0308/214611.928661:ERROR:bus.cc(398)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[main 2023-03-09T02:46:11.928Z] windowsManager#open pathsToOpen [
  {
    backupPath: '/home/florian/.config/VSCodium/Backups/1678305453535',
    remoteAuthority: undefined
  }
]
[main 2023-03-09T02:46:11.928Z] windowsManager#doOpenEmpty {
  restore: true,
  remoteAuthority: undefined,
  filesToOpen: undefined,
  forceNewWindow: true
}
[main 2023-03-09T02:46:11.929Z] IPC Object URL: Registered new channel vscode:78e49a29-8909-4fa3-9e9f-6d176d61f033.
[main 2023-03-09T02:46:11.929Z] window#validateWindowState: validating window state on 1 display(s) { mode: 1, x: 0, y: 143, width: 1024, height: 768 }
[main 2023-03-09T02:46:11.930Z] window#validateWindowState: 1 monitor working area { x: 0, y: 32, width: 2560, height: 1568 }
[main 2023-03-09T02:46:11.930Z] window#ctor: using window state { mode: 1, x: 0, y: 143, width: 1024, height: 768 }
[7422:0308/214611.933047:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[7422:0308/214611.933189:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[7422:0308/214611.933268:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[7422:0308/214611.933545:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[7422:0308/214611.933630:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[7422:0308/214611.933663:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[7422:0308/214611.933750:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[7422:0308/214611.935712:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[main 2023-03-09T02:46:11.969Z] window#load: attempt to load window (id: 1)
[main 2023-03-09T02:46:11.979Z] windowsManager#open used window count 1 (workspacesToOpen: 0, foldersToOpen: 0, emptyToRestore: 1, emptyToOpen: 0)
[main 2023-03-09T02:46:11.979Z] lifecycle (main): phase changed (value: 3)
[main 2023-03-09T02:46:11.980Z] update#setState idle
[main 2023-03-09T02:46:11.980Z] resolveShellEnv(): skipped (VSCODE_CLI is set)
[main 2023-03-09T02:46:11.991Z] [File Watcher (node.js)] Started watching: '/home/florian/.config/VSCodium/User'
[7356:0308/214611.992548:WARNING:power_observer_linux.cc(176)] Failed to connect to PrepareForShutdown
[7356:0308/214611.992615:WARNING:power_observer_linux.cc(176)] Failed to connect to PrepareForSleep
[7356:0308/214611.992654:WARNING:power_observer_linux.cc(65)] org.freedesktop.login1 not available
[main 2023-03-09T02:46:12.009Z] [File Watcher (node.js)] Error: ENOENT: no such file or directory, stat '/home/florian/.config/VSCodium/User/settings.json'
[7441:0308/214612.017978:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[7441:0308/214612.018160:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[7441:0308/214612.018259:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[7441:0308/214612.022810:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[7441:0308/214612.022921:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[7441:0308/214612.022958:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[7441:0308/214612.022995:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[7441:0308/214612.025458:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[7448:0308/214612.066681:WARNING:sandbox_linux.cc(376)] InitializeSandbox() called with multiple threads in process gpu-process.
MESA-LOADER: failed to open iris: /run/opengl-driver/lib/dri/iris_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load driver: iris
MESA-LOADER: failed to open zink: /run/opengl-driver/lib/dri/zink_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load driver: zink
MESA-LOADER: failed to open kms_swrast: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load driver: kms_swrast
MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load swrast driver
[main 2023-03-09T02:46:12.125Z] resolveShellEnv(): skipped (VSCODE_CLI is set)
[7439:0308/214612.129816:ERROR:command_buffer_proxy_impl.cc(126)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
[7356:0308/214612.901107:INFO:CONSOLE(616)] "%cTRACE color: #888 workbench#open(): with configuration {"_":[],"diff":false,"merge":false,"add":false,"goto":false,"new-window":false,"reuse-window":false,"wait":false,"help":false,"list-extensions":false,"show-versions":false,"pre-release":false,"version":false,"verbose":true,"status":false,"prof-startup":false,"no-cached-data":false,"prof-v8-extensions":false,"disable-extensions":false,"disable-gpu":false,"ms-enable-electron-run-as-node":true,"telemetry":false,"debugRenderer":false,"enable-smoke-test-driver":false,"logExtensionHostCommunication":false,"skip-release-notes":false,"skip-welcome":false,"disable-telemetry":false,"disable-updates":false,"disable-keytar":false,"disable-workspace-trust":false,"disable-crash-reporter":false,"skip-add-to-recently-opened":false,"unity-launch":false,"open-url":false,"file-write":false,"file-chmod":false,"force":false,"do-not-sync":false,"trace":false,"force-user-env":false,"force-disable-user-env":false,"open-devtools":false,"__enable-file-policy":false,"enable-coi":false,"no-proxy-server":false,"no-sandbox":false,"nolazy":false,"force-renderer-accessibility":false,"ignore-certificate-errors":false,"allow-insecure-localhost":false,"disable-dev-shm-usage":false,"profile-temp":false,"logsPath":"/home/florian/.config/VSCodium/logs/20230308T214611","machineId":"efff152d05c84ba140cbe3b1db6a65480685d5712bc6478411fcfae3b1044c73","windowId":1,"mainPid":7356,"appRoot":"/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app","execPath":"/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/codium","codeCachePath":"/home/florian/.config/VSCodium/CachedData/d48b950f7741008f7fb375881b45188dd73ecac4","backupPath":"/home/florian/.config/VSCodium/Backups/1678305453535","profiles":{"all":[{"id":"__default__profile__","name":"Default","location":{"scheme":"file","authority":"","path":"/home/florian/.config/VSCodium/User","query":"","fragment":"","_formatted":null,"_fsPath":null},"isDefault":true,"globalStorageHome":{"scheme":"file","authority":"","path":"/home/florian/.config/VSCodium/User/globalStorage","query":"","fragment":"","_formatted":null,"_fsPath":"/home/florian/.config/VSCodium/User/globalStorage"},"settingsResource":{"scheme":"file","authority":"","path":"/home/florian/.config/VSCodium/User/settings.json","query":"","fragment":"","_formatted":null,"_fsPath":null},"keybindingsResource":{"scheme":"file","authority":"","path":"/home/florian/.config/VSCodium/User/keybindings.json","query":"","fragment":"","_formatted":null,"_fsPath":null},"tasksResource":{"scheme":"file","authority":"","path":"/home/florian/.config/VSCodium/User/tasks.json","query":"","fragment":"","_formatted":null,"_fsPath":null},"snippetsHome":{"scheme":"file","authority":"","path":"/home/florian/.config/VSCodium/User/snippets","query":"","fragment":"","_formatted":null,"_fsPath":null},"extensionsResource":{"scheme":"file","authority":"","path":"/home/florian/.vscode-oss/extensions/extensions.json","query":"","fragment":"","_formatted":null,"_fsPath":null}}],"profile":"[Circular]"},"homeDir":"/home/florian","tmpDir":"/tmp","userDataDir":"/home/florian/.config/VSCodium","userEnv":{"VSCODE_IPC_HOOK":"/run/user/1000/vscode-c12701f2-1.75.0-main.sock","VSCODE_NLS_CONFIG":"{\"locale\":\"en-us\",\"availableLanguages\":{},\"_languagePackSupport\":true}"},"logLevel":1,"loggers":{"window":[],"global":[{"resource":{"scheme":"file","authority":"","path":"/home/florian/.config/VSCodium/logs/20230308T214611/main.log","query":"","fragment":"","_formatted":"file:///home/florian/.config/VSCodium/logs/20230308T214611/main.log","_fsPath":"/home/florian/.config/VSCodium/logs/20230308T214611/main.log"},"id":"mainLog","name":"Main"}]},"product":{"nameShort":"VSCodium","nameLong":"VSCodium","applicationName":"codium","dataFolderName":".vscode-oss","win32MutexName":"vscodium","licenseName":"MIT","licenseUrl":"https://github.com/VSCodium/vscodium/blob/master/LICENSE","serverGreeting":[],"serverLicense":[],"serverLicensePrompt":"","serverApplicationName":"codium-server","serverDataFolderName":".vscodium-server","tunnelApplicationName":"code-tunnel-oss","win32DirName":"VSCodium","win32NameVersion":"VSCodium","win32RegValueName":"VSCodium","win32AppId":"{{763CBF88-25C6-4B10-952F-326AE657F16B}","win32x64AppId":"{{88DA3577-054F-4CA1-8122-7D820494CFFB}","win32arm64AppId":"{{67DEE444-3D04-4258-B92A-BC1F0FF2CAE4}","win32UserAppId":"{{0FD05EB4-651E-4E78-A062-515204B47A3A}","win32x64UserAppId":"{{2E1F05D1-C245-4562-81EE-28188DB6FD17}","win32arm64UserAppId":"{{57FD70A5-1B8D-4875-9F40-C5553F094828}","win32AppUserModelId":"VSCodium.VSCodium","win32ShellNameShort":"VSCodium","darwinBundleIdentifier":"com.vscodium","linuxIconName":"vscodium","licenseFileName":"LICENSE.txt","reportIssueUrl":"https://github.com/VSCodium/vscodium/issues/new","urlProtocol":"vscodium","webviewContentExternalBaseUrlTemplate":"https://{{uuid}}.vscode-cdn.net/insider/ef65ac1ba57f57f2a3961bfe94aa20481caca4c6/out/vs/workbench/contrib/webview/browser/pre/","builtInExtensions":[{"name":"ms-vscode.js-debug-companion","version":"1.0.18","repo":"https://github.com/microsoft/vscode-js-debug-companion","metadata":{"id":"99cb0b7f-7354-4278-b8da-6cc79972169d","publisherId":{"publisherId":"5f5636e7-69ed-4afe-b5d6-8d231fb3d3ee","publisherName":"ms-vscode","displayName":"Microsoft","flags":"verified"},"publisherDisplayName":"Microsoft"}},{"name":"ms-vscode.js-debug","version":"1.75.1","repo":"https://github.com/microsoft/vscode-js-debug","metadata":{"id":"25629058-ddac-4e17-abba-74678e126c5d","publisherId":{"publisherId":"5f5636e7-69ed-4afe-b5d6-8d231fb3d3ee","publisherName":"ms-vscode","displayName":"Microsoft","flags":"verified"},"publisherDisplayName":"Microsoft"}},{"name":"ms-vscode.vscode-js-profile-table","version":"1.0.3","repo":"https://github.com/microsoft/vscode-js-profile-visualizer","metadata":{"id":"7e52b41b-71ad-457b-ab7e-0620f1fc4feb","publisherId":{"publisherId":"5f5636e7-69ed-4afe-b5d6-8d231fb3d3ee","publisherName":"ms-vscode","displayName":"Microsoft","flags":"verified"},"publisherDisplayName":"Microsoft"}}],"checksumFailMoreInfoUrl":"https://go.microsoft.com/fwlink/?LinkId=828886","documentationUrl":"https://go.microsoft.com/fwlink/?LinkID=533484#vscode","extensionsGallery":{"serviceUrl":"https://open-vsx.org/vscode/gallery","itemUrl":"https://open-vsx.org/vscode/item"},"introductoryVideosUrl":"https://go.microsoft.com/fwlink/?linkid=832146","keyboardShortcutsUrlLinux":"https://go.microsoft.com/fwlink/?linkid=832144","keyboardShortcutsUrlMac":"https://go.microsoft.com/fwlink/?linkid=832143","keyboardShortcutsUrlWin":"https://go.microsoft.com/fwlink/?linkid=832145","linkProtectionTrustedDomains":["https://open-vsx.org"],"releaseNotesUrl":"https://go.microsoft.com/fwlink/?LinkID=533483#vscode","requestFeatureUrl":"https://go.microsoft.com/fwlink/?LinkID=533482","tipsAndTricksUrl":"https://go.microsoft.com/fwlink/?linkid=852118","twitterUrl":"https://go.microsoft.com/fwlink/?LinkID=533687","updateUrl":"https://vscodium.now.sh","quality":"stable","extensionAllowedBadgeProviders":["api.bintray.com","api.travis-ci.com","api.travis-ci.org","app.fossa.io","badge.buildkite.com","badge.fury.io","badge.waffle.io","badgen.net","badges.frapsoft.com","badges.gitter.im","badges.greenkeeper.io","cdn.travis-ci.com","cdn.travis-ci.org","ci.appveyor.com","circleci.com","cla.opensource.microsoft.com","codacy.com","codeclimate.com","codecov.io","coveralls.io","david-dm.org","deepscan.io","dev.azure.com","docs.rs","flat.badgen.net","gemnasium.com","githost.io","gitlab.com","godoc.org","goreportcard.com","img.shields.io","isitmaintained.com","marketplace.visualstudio.com","nodesecurity.io","opencollective.com","snyk.io","travis-ci.com","travis-ci.org","visualstudio.com","vsmarketplacebadge.apphb.com","www.bithound.io","www.versioneye.com"],"extensionAllowedBadgeProvidersRegex":["^https:\\/\\/github\\.com\\/[^/]+\\/[^/]+\\/(actions\\/)?workflows\\/.*badge\\.svg"],"extensionEnabledApiProposals":{"ms-vscode.vscode-selfhost-test-provider":["testObserver","testContinuousRun"],"VisualStudioExptTeam.vscodeintellicode-completions":["inlineCompletionsAdditions"],"ms-vsliveshare.vsliveshare":["contribMenuBarHome","diffCommand","documentFiltersExclusive","fileSearchProvider","findTextInFiles","notebookCellExecutionState","notebookLiveShare","terminalDimensions","terminalDataWriteEvent","textSearchProvider"],"ms-vscode.js-debug":["portsAttributes","findTextInFiles","workspaceTrust","tunnels"],"ms-toolsai.vscode-ai-remote":["resolvers"],"ms-python.python":["quickPickSortByLabel","testObserver"],"ms-dotnettools.dotnet-interactive-vscode":["notebookMessaging"],"GitHub.codespaces":["contribEditSessions","contribMenuBarHome","contribRemoteHelp","contribViewsRemote","resolvers","tunnels","terminalDataWriteEvent","treeViewReveal","notebookKernelSource"],"ms-vscode.azure-repos":["extensionRuntime","fileSearchProvider","textSearchProvider"],"ms-vscode.remote-repositories":["contribEditSessions","contribRemoteHelp","contribMenuBarHome","contribViewsRemote","contribViewsWelcome","contribShareMenu","documentFiltersExclusive","editSessionIdentityProvider","extensionRuntime","fileSearchProvider","quickPickSortByLabel","workspaceTrust","scmActionButton","scmSelectedProvider","scmValidation","textSearchProvider","timeline"],"ms-vscode-remote.remote-wsl":["resolvers","contribRemoteHelp","contribViewsRemote","telemetry"],"ms-vscode-remote.remote-ssh":["resolvers","tunnels","terminalDataWriteEvent","contribRemoteHelp","contribViewsRemote","telemetry"],"ms-vscode.remote-server":["resolvers"],"ms-vscode.remote-explorer":["contribRemoteHelp","contribViewsRemote","extensionsAny"],"ms-vscode-remote.remote-containers":["contribEditSessions","resolvers","tunnels","workspaceTrust","terminalDimensions","contribRemoteHelp","contribViewsRemote"],"ms-vscode.js-debug-nightly":["portsAttributes","findTextInFiles","workspaceTrust","tunnels"],"ms-vscode.lsif-browser":["documentFiltersExclusive"],"GitHub.vscode-pull-request-github":["contribCommentThreadAdditionalMenu","tokenInformation","commentsResolvedState","contribShareMenu","contribCommentPeekContext","treeItemCheckbox","codiconDecoration","diffCommand","contribCommentEditorActionsMenu","quickDiffProvider"],"GitHub.copilot":["inlineCompletionsAdditions"],"GitHub.copilot-nightly":["inlineCompletionsAdditions"],"GitHub.remotehub":["contribRemoteHelp","contribMenuBarHome","contribViewsRemote","contribViewsWelcome","documentFiltersExclusive","extensionRuntime","fileSearchProvider","quickPickSortByLabel","workspaceTrust","scmSelectedProvider","scmValidation","textSearchProvider","timeline"],"ms-python.gather":["notebookCellExecutionState"],"ms-python.vscode-pylance":["notebookCellExecutionState"],"ms-toolsai.jupyter-renderers":["contribNotebookStaticPreloads"],"ms-toolsai.jupyter":["notebookControllerKind","notebookDeprecated","notebookMessaging","notebookMime","notebookCellExecutionState","portsAttributes","quickPickSortByLabel","notebookKernelSource","interactiveWindow","notebookControllerAffinityHidden","contribNotebookStaticPreloads"],"dbaeumer.vscode-eslint":["notebookCellExecutionState"],"ms-vscode.azure-sphere-tools-ui":["tunnels"],"ms-azuretools.vscode-azureappservice":["terminalDataWriteEvent"],"ms-vscode.anycode":["extensionsAny"],"ms-vscode.cpptools":["terminalDataWriteEvent"],"redhat.java":["documentPaste"],"jeanp413.open-remote-ssh":["resolvers","tunnels","terminalDataWriteEvent","contribRemoteHelp","contribViewsRemote"]},"extensionKind":{"Shan.code-settings-sync":["ui"],"shalldie.background":["ui"],"techer.open-in-browser":["ui"],"CoenraadS.bracket-pair-colorizer-2":["ui"],"CoenraadS.bracket-pair-colorizer":["ui","workspace"],"hiro-sun.vscode-emacs":["ui","workspace"],"hnw.vscode-auto-open-markdown-preview":["ui","workspace"],"wayou.vscode-todo-highlight":["ui","workspace"],"aaron-bond.better-comments":["ui","workspace"],"vscodevim.vim":["ui"],"ollyhayes.colmak-vim":["ui"]},"extensionPointExtensionKind":{"typescriptServerPlugins":["workspace"]},"extensionSyncedKeys":{"ritwickdey.liveserver":["liveServer.setup.version"]},"extensionVirtualWorkspacesSupport":{"esbenp.prettier-vscode":{"default":false},"msjsdiag.debugger-for-chrome":{"default":false},"redhat.java":{"default":false},"HookyQR.beautify":{"default":false},"ritwickdey.LiveServer":{"default":false},"VisualStudioExptTeam.vscodeintellicode":{"default":false},"octref.vetur":{"default":false},"formulahendry.code-runner":{"default":false},"xdebug.php-debug":{"default":false},"ms-mssql.mssql":{"default":false},"christian-kohler.path-intellisense":{"default":false},"eg2.tslint":{"default":false},"eg2.vscode-npm-script":{"default":false},"donjayamanne.githistory":{"default":false},"Zignd.html-css-class-completion":{"default":false},"christian-kohler.npm-intellisense":{"default":false},"EditorConfig.EditorConfig":{"default":false},"austin.code-gnu-global":{"default":false},"johnpapa.Angular2":{"default":false},"ms-vscode.vscode-typescript-tslint-plugin":{"default":false},"DotJoshJohnson.xml":{"default":false},"techer.open-in-browser":{"default":false},"tht13.python":{"default":false},"bmewburn.vscode-intelephense-client":{"default":false},"Angular.ng-template":{"default":false},"xdebug.php-pack":{"default":false},"dbaeumer.jshint":{"default":false},"yzhang.markdown-all-in-one":{"default":false},"Dart-Code.flutter":{"default":false},"streetsidesoftware.code-spell-checker":{"default":false},"rebornix.Ruby":{"default":false},"ms-vscode.sublime-keybindings":{"default":false},"mitaki28.vscode-clang":{"default":false},"steoates.autoimport":{"default":false},"donjayamanne.python-extension-pack":{"default":false},"shd101wyy.markdown-preview-enhanced":{"default":false},"mikestead.dotenv":{"default":false},"pranaygp.vscode-css-peek":{"default":false},"ikappas.phpcs":{"default":false},"platformio.platformio-ide":{"default":false},"jchannon.csharpextensions":{"default":false},"gruntfuggly.todo-tree":{"default":false}},"commit":"d48b950f7741008f7fb375881b45188dd73ecac4","date":"2023-02-02T22:14:58.243Z","checksums":{"vs/base/parts/sandbox/electron-browser/preload.js":"O9dn5NWpsQ2riP49hK/gZA","vs/workbench/workbench.desktop.main.js":"F2IzdHB71+hqIkPI/kWcvA","vs/workbench/workbench.desktop.main.css":"cscZM9UBRh7ZZvtMuTUSVg","vs/workbench/api/node/extensionHostProcess.js":"ZHLEGpxk0+en2RAOLaf5KQ","vs/code/electron-sandbox/workbench/workbench.html":"kBzJQyfJLjIyKztyISaZ8Q","vs/code/electron-sandbox/workbench/workbench.js":"RJFwQi1PCNLKUa8jUfLHAw"},"version":"1.75.0","release":"23033"},"isInitialStartup":true,"perfMarks":[{"name":"code/timeOrigin","startTime":1678329971518.696},{"name":"code/didStartMain","startTime":1678329971657},{"name":"code/willStartCrashReporter","startTime":1678329971666},{"name":"code/didStartCrashReporter","startTime":1678329971666},{"name":"code/mainAppReady","startTime":1678329971769},{"name":"code/willLoadMainBundle","startTime":1678329971772},{"name":"code/fork/willLoadCode","startTime":1678329971802},{"name":"code/registerFilesystem/file","startTime":1678329971885},{"name":"code/didLoadMainBundle","startTime":1678329971898},{"name":"code/willStartMainServer","startTime":1678329971911},{"name":"code/didStartMainServer","startTime":1678329971913},{"name":"code/willCreateCodeWindow","startTime":1678329971929},{"name":"code/willRestoreCodeWindowState","startTime":1678329971929},{"name":"code/didRestoreCodeWindowState","startTime":1678329971930},{"name":"code/willCreateCodeBrowserWindow","startTime":1678329971930},{"name":"code/didCreateCodeBrowserWindow","startTime":1678329971968},{"name":"code/didCreateCodeWindow","startTime":1678329971968},{"name":"code/willOpenNewWindow","startTime":1678329971969}],"os":{"release":"6.1.15","hostname":"gram2022"},"autoDetectHighContrast":true,"autoDetectColorScheme":false,"accessibilitySupport":false,"colorScheme":{"dark":false,"highContrast":false},"fullscreen":false,"maximized":false}", source: vscode-file://vscode-app/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (616)
[7356:0308/214612.901246:INFO:CONSOLE(616)] "%cTRACE color: #888 Renderer->SharedProcess#connect", source: vscode-file://vscode-app/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (616)
[7356:0308/214612.917410:INFO:CONSOLE(616)] "%cTRACE color: #888 Renderer->SharedProcess#createWorker", source: vscode-file://vscode-app/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (616)
[main 2023-03-09T02:46:12.921Z] StorageMainService: creating workspace storage (1678305453535)
[7356:0308/214612.934979:INFO:CONSOLE(616)] "%cTRACE color: #888 Error while resolving configuration file 'vscode-userdata:/home/florian/.config/VSCodium/User/settings.json': Unable to read file 'vscode-userdata:/home/florian/.config/VSCodium/User/settings.json' (Error: Unable to resolve nonexistent file 'vscode-userdata:/home/florian/.config/VSCodium/User/settings.json')", source: vscode-file://vscode-app/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (616)
[7356:0308/214612.935246:INFO:CONSOLE(616)] "%cTRACE color: #888 Error while resolving configuration file 'vscode-userdata:/home/florian/.config/VSCodium/User/tasks.json': Unable to read file 'vscode-userdata:/home/florian/.config/VSCodium/User/tasks.json' (Error: Unable to resolve nonexistent file 'vscode-userdata:/home/florian/.config/VSCodium/User/tasks.json')", source: vscode-file://vscode-app/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (616)
[7356:0308/214612.943583:INFO:CONSOLE(616)] "%cTRACE color: #888 [lifecycle] starting up (startup kind: 1)", source: vscode-file://vscode-app/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (616)
[7356:0308/214612.944261:INFO:CONSOLE(616)] "%cTRACE color: #888 lifecycle: phase changed (value: 2)", source: vscode-file://vscode-app/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (616)
[7356:0308/214612.946930:INFO:CONSOLE(616)] "%c WARN color: #993 Via 'product.json#extensionEnabledApiProposals' extension 'github.vscode-pull-request-github' wants API proposal 'commentsResolvedState' but that proposal DOES NOT EXIST. Likely, the proposal has been finalized (check 'vscode.d.ts') or was abandoned.", source: vscode-file://vscode-app/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (616)
[7356:0308/214612.962511:INFO:CONSOLE(616)] "%cTRACE color: #888 Skipping initializing user data in desktop", source: vscode-file://vscode-app/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (616)
[7356:0308/214613.023135:INFO:CONSOLE(616)] "%cTRACE color: #888 TimelineService#registerTimelineProvider: id=timeline.localHistory", source: vscode-file://vscode-app/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (616)
Renderer process crashed - see https://www.electronjs.org/docs/tutorial/application-debugging for potential debugging information.
[main 2023-03-09T02:46:13.041Z] CodeWindow: renderer process gone (reason: crashed, code: 5)
[main 2023-03-09T02:46:14.411Z] IPC Object URL: Removed channel vscode:78e49a29-8909-4fa3-9e9f-6d176d61f033.
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at n.send (node:electron/js2c/browser_init:165:417)
    at b.send (node:electron/js2c/browser_init:161:2494)
    at E.send (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:16:79583)
    at c.sendBuffer (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:23:4966)
    at c.send (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:23:4906)
    at c.sendResponse (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:23:4761)
    at /nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:24:342
    at v.invoke (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:145)
    at m.deliver (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:2559)
    at o.fire (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:2137)
    at /nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:17:19606
    at v.invoke (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:145)
    at m.deliver (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:2559)
    at o.fire (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:2137)
    at /nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:17:19424
    at v.invoke (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:145)
    at m.deliver (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:2559)
    at o.fire (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:2137)
    at P.deregisterLogger (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:40:7219)
    at P.deregisterLogger (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:40:57229)
    at P.deregisterLoggers (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:40:58039)
    at ct.dispose (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:84:5686)
    at BrowserWindow.<anonymous> (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:83:55248)
    at BrowserWindow.emit (node:events:538:35)
    at ct.destroyWindow (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:83:60733)
    at ct.onWindowError (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:83:59017)
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at n.send (node:electron/js2c/browser_init:165:417)
    at b.send (node:electron/js2c/browser_init:161:2494)
    at E.send (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:16:79583)
    at c.sendBuffer (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:23:4966)
    at c.send (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:23:4906)
    at c.sendResponse (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:23:4761)
    at /nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:24:342
    at v.invoke (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:145)
    at m.deliver (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:2559)
    at o.fire (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:2137)
    at /nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:17:19606
    at v.invoke (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:145)
    at m.deliver (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:2559)
    at o.fire (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:2137)
    at /nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:17:19424
    at v.invoke (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:145)
    at m.deliver (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:2559)
    at o.fire (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:19:2137)
    at P.deregisterLogger (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:40:7219)
    at P.deregisterLogger (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:40:57229)
    at P.deregisterLoggers (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:40:58039)
    at ct.dispose (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:84:5686)
    at BrowserWindow.<anonymous> (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:83:55248)
    at BrowserWindow.emit (node:events:538:35)
    at ct.destroyWindow (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:83:60733)
    at ct.onWindowError (/nix/store/zwn5nb50sxd5vznarwmjwi10ph25lhrr-vscodium-1.75.0.23033/lib/vscode/resources/app/out/vs/code/electron-main/main.js:83:59017)
[main 2023-03-09T02:46:14.413Z] Lifecycle#window.on('closed') - window ID 1
[main 2023-03-09T02:46:14.414Z] Lifecycle#onWillShutdown.fire()
[main 2023-03-09T02:46:14.416Z] storageMainService#onWillShutdown()
[main 2023-03-09T02:46:14.416Z] Lifecycle#app.on(window-all-closed)
[main 2023-03-09T02:46:14.417Z] Lifecycle#app.on(before-quit)
[main 2023-03-09T02:46:14.417Z] Lifecycle#onBeforeShutdown.fire()
[main 2023-03-09T02:46:14.417Z] [WindowsStateHandler] onBeforeShutdown {
  lastActiveWindow: {
    workspaceIdentifier: undefined,
    folder: undefined,
    backupPath: '/home/florian/.config/VSCodium/Backups/1678305453535',
    remoteAuthority: undefined,
    uiState: [Object: null prototype] {
      mode: 1,
      x: 0,
      y: 180,
      width: 1024,
      height: 768
    }
  },
  lastPluginDevelopmentHostWindow: undefined,
  openedWindows: []
}
[main 2023-03-09T02:46:14.417Z] Lifecycle#app.on(will-quit)
[main 2023-03-09T02:46:14.419Z] [File Watcher (node.js)] Request to stop watching: /home/florian/.config/VSCodium/User,/home/florian/.config/VSCodium/User/settings.json
[main 2023-03-09T02:46:14.419Z] [File Watcher (node.js)] stopping file watcher on /home/florian/.config/VSCodium/User
[main 2023-03-09T02:46:14.419Z] [File Watcher (node.js)] stopping file watcher on /home/florian/.config/VSCodium/User/settings.json
[main 2023-03-09T02:46:14.423Z] StorageMainService: closed application storage
[main 2023-03-09T02:46:14.423Z] StorageMainService: closed workspace storage (1678305453535)
` ` `

### Metadata
` ` `
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/crx575dqd0kpvqmimh623lwsm35fqsy8-nix-info
copying path '/nix/store/crx575dqd0kpvqmimh623lwsm35fqsy8-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.15, Guix System, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixpkgs-23.05pre461344.1eeea1f1922"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
` ` `

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220260
