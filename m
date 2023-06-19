From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unityhub on unstable(3.4.2) can't open Unity Editor 2019.4.39f1
Date: Mon, 19 Jun 2023 11:31:05 +0000
Message-ID: <236381.c1597019413@nixpkgs.nixlore.dev>
In-Reply-To: <236381@nixpkgs.nixlore.dev>
References: <236381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236381#issuecomment-1597019413
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renamed the project to `My-project`, strangely that project is for unity 2021, not unity 2019, but either way it still didn't work, here is the new log file https://drive.google.com/file/d/1GYiMCjBSaxn8zJyNHgKhMe3Aw-d9dLFL/view?usp=sharing. The project I tried to open with unity 2019 is called `outer-wilds-unity-example`.
Found these strange messages on line 2301, it is erroring when creating a new project, but the editor was spawned to open an existing project.
```
{"timestamp":"2023-06-07T01:24:10.334Z","level":"info","moduleName":"LaunchProcess","message":"[ 'Spawning editor instance with command: ', '/home/locochoco/Unity/Hub/Editor/2019.4.39f1/Editor/Unity', ', and arguments: ', [ '-projectpath', '/home/locochoco/ow-mods/unity-projects/outer-wilds-unity-template', '-useHub', '-hubIPC', '-cloudEnvironment', 'production', '-licensingIpc', 'LicenseClient-locochoco', '-hubSessionId', '8d1c7d7e-8939-454d-b4de-501ad6cd2f8b', '-accessToken', 'nSDir10xvwQVkOmLjifCyw2ZbPn7ANCvCgQRrMcwHjU004f' ] ]"}
{"timestamp":"2023-06-07T01:24:10.347Z","level":"info","moduleName":"LicensingSdkService","message":"[ 'Get all entitlement groups' ]"}
{"timestamp":"2023-06-07T01:24:10.347Z","level":"info","moduleName":"LaunchProcess","message":"[ 'child process exited with code 127' ]"}
{"timestamp":"2023-06-07T01:24:10.363Z","level":"info","moduleName":"LicensingSdkService","message":"[ 'Successfully received all entitlement groups details' ]"}
{"timestamp":"2023-06-07T01:24:10.363Z","level":"info","moduleName":"LicensingSdkService","message":"[ 'Received 1 entitlement groups' ]"}
{"timestamp":"2023-06-07T01:24:10.363Z","level":"info","moduleName":"LicensingSdkService","message":"[ 'Get all entitlement groups' ]"}
{"timestamp":"2023-06-07T01:24:10.378Z","level":"info","moduleName":"LicensingSdkService","message":"[ 'Successfully received all entitlement groups details' ]"}
{"timestamp":"2023-06-07T01:24:10.378Z","level":"info","moduleName":"LicensingSdkService","message":"[ 'Received 1 entitlement groups' ]"}
{"timestamp":"2023-06-07T01:24:12.901Z","level":"info","moduleName":"LicensingSdkService","message":"[ 'checkEntitlements: checking entitlements for: com.unity.editor.ui' ]"}
{"timestamp":"2023-06-07T01:24:12.916Z","level":"info","moduleName":"LicensingSdkService","message":"[ 'Successfully checked for entitlements request.' ]"}
{"timestamp":"2023-06-07T01:24:12.920Z","level":"info","moduleName":"LicensingSdkService","message":"[ 'Get all entitlement groups' ]"}
{"timestamp":"2023-06-07T01:24:12.923Z","level":"error","moduleName":"LocalProjectService","message":"[\n  'Error while opening a local new project: ',\n  ProjectError\n      at ProjectValidatorService.<anonymous> (/nix/store/s9q86w3i8a2djjgp86z74ly54bkkp8h6-unityhub-3.4.2/opt/unityhub/resources/app.asar/build/main/services/projectService/ProjectValidatorService.js:51:23)\n      at Generator.next (<anonymous>)\n      at fulfilled (/nix/store/s9q86w3i8a2djjgp86z74ly54bkkp8h6-unityhub-3.4.2/opt/unityhub/resources/app.asar/build/main/services/projectService/ProjectValidatorService.js:5:58) {\n    errorCode: 'ERROR.PROJECT.PATH_NOT_FOUND',\n    projectName: undefined,\n    projectVersion: undefined,\n    projectArchitecture: undefined,\n    projectPath: undefined\n  }\n]"}
{"timestamp":"2023-06-07T01:24:12.924Z","level":"error","moduleName":"LocalProjectService","message":"[ 'Error while opening project: {\"code\":400,\"error\":{\"errorCode\":\"ERROR.PROJECT.PATH_NOT_FOUND\",\"projectName\":\"My project (1)\",\"projectVersion\":\"2019.4.39f1\",\"projectArchitecture\":\"x86_64\",\"projectPath\":\"/home/locochoco/ow-mods/unity-projects/My project (1)\"}}' ]"}
```
