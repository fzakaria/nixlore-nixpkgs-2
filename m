From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: 7.2.2 -> 7.3.0
Date: Fri, 10 Feb 2023 10:21:03 +0000
Message-ID: <214025.c1425573226@nixpkgs.nixlore.dev>
In-Reply-To: <214025@nixpkgs.nixlore.dev>
References: <214025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214025#issuecomment-1425573226
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BUT I had some other issues in `onlyoffice-docservice.service`:

1) Permission
    - Context: mode bits of `/var/www/onlyoffice/documentserver` are 700, with ownership `onlyoffice:onlyoffice`.
   - Manual fix: `sudo chmod +x /var/lib/onlyoffice/documentserver`
   - The Error:
```
onlyoffice-wrapper: [ERROR] [localhost] [docId] [userId] nodeJS - healthCheck error Error: EACCES: permission denied, mkdir '/var/lib/onlyoffice/documentserver/App_Data/cache/files/data'
```
The folder is created with mentioned permissions (`umask 077`) [here](https://github.com/NixOS/nixpkgs/blob/fab09085df1b60d6a0870c8a89ce26d5a4a708c2/nixos/modules/services/web-apps/onlyoffice.nix#L227-L228).
This issue might have been present even before this update.
Should we alter the prestart script? (I still have not understood in detail why nginx throws an error while caddy seems to work with these permissions.)

---

2) Error after editing file.

`onlyoffice-docservice.service` tries to run `/var/www/onlyoffice/documentserver/server/FileConverter/bin/x2t` causing SIGILL due to ONLYOFFICE's files (incl. bin/ symlinks) being located under `/var/lib/` rather than `/var/www/`.

snippet of `journalctl -u onlyoffice-docservice.service`
```
 [2023-02-10T11:01:17.566] [ERROR] [localhost] [247610318] [<user>] nodeJS - error spawnAsync Error: /var/www/onlyoffice/documentserver/server/FileConverter/bin/x2t exited with signal: SIGILL
     at ChildProcess.completionListener (/snapshot/server/build/server/FileConverter/node_modules/@expo/spawn-async/build/spawnAsync.js:40:23)
     at Object.onceWrapper (events.js:520:26)
     at ChildProcess.emit (events.js:400:28)
     at maybeClose (internal/child_process.js:1088:16)
     at Process.ChildProcess._handle.onexit (internal/child_process.js:296:5)
     ...
     at spawnAsync (/snapshot/server/build/server/FileConverter/node_modules/@expo/spawn-async/build/spawnAsync.js:7:23)
     at spawnProcess (/snapshot/server/build/server/FileConverter/sources/converter.js)
     at spawnProcess.next (<anonymous>)
     at ExecuteTask (/snapshot/server/build/server/FileConverter/sources/converter.js)
     at ExecuteTask.next (<anonymous>)
     at /snapshot/server/build/server/FileConverter/sources/converter.js
     at Generator.next (<anonymous>)
     at onFulfilled (/snapshot/server/build/server/FileConverter/node_modules/co/index.js:65:19)
     at processTicksAndRejections (internal/process/task_queues.js:95:5)
 [2023-02-10T11:01:17.567] [ERROR] [localhost] [247610318] [<user>] nodeJS - stdout:
 [2023-02-10T11:01:17.567] [ERROR] [localhost] [247610318] [<user>] nodeJS - stderr:TypeError: Cannot read property 'length' of undefined
     at Object.d.AscCommon.QS.decode.d.AscCommon.QS.decode (<anonymous>:13048:267)
     at r (<anonymous>:12955:20)
     at C.Bq (<anonymous>:12976:452)
     at Object.Bq (<anonymous>:12981:234)
     at Ub.kAd (<anonymous>:10736:45)
     at Ub.kAd (<anonymous>:11025:221)
     at <anonymous>:10677:440
     at ra (<anonymous>:10000:311)
     at Object.H.AscCommon.FSh (<anonymous>:10182:357)
     at Ub.j5 (<anonymous>:10677:401)
 Uncaught TypeError: Cannot read property 'length' of undefined
 #
 # Fatal error in v8::ToLocalChecked
 # Empty MaybeLocal.
 #
 [2023-02-10T11:01:17.567] [ERROR] [localhost] [247610318] [<user>] nodeJS - ExitCode (code=0;signal=SIGILL;error:-80)
```
---

3) Error opening non-cached file.

snippet of `journalctl -u onlyoffice-docservice.service`
```
[2023-02-10T11:22:24.784] [WARN] [localhost] [docId] [userId] nodeJS - 0
[2023-02-10T11:22:24.784] [WARN] [localhost] [docId] [userId] nodeJS - Transport unknown
[2023-02-10T11:22:24.784] [WARN] [localhost] [docId] [userId] nodeJS - { transport: undefined }
[2023-02-10T11:22:27.078] [WARN] [localhost] [docId] [userId] nodeJS - <ref *2> IncomingMessage {
  _readableState: ReadableState {
    objectMode: false,
    highWaterMark: 16384,
    buffer: BufferList { head: null, tail: null, length: 0 },
    length: 0,
    pipes: [],
    flowing: null,
    ended: false,
    endEmitted: false,
    reading: false,
    sync: true,
    needReadable: false,
    emittedReadable: false,
    readableListening: false,
    resumeScheduled: false,
    errorEmitted: false,
    emitClose: true,
    autoDestroy: false,
    destroyed: false,
    errored: null,
    closed: false,
    closeEmitted: false,
    defaultEncoding: 'utf8',
    awaitDrainWriters: null,
    multiAwaitDrain: false,
    readingMore: true,
    dataEmitted: false,
    decoder: null,
    encoding: null,
    [Symbol(kPaused)]: null
  },
  _events: [Object: null prototype] { end: [Function: clearRequestTimeout] },
  _eventsCount: 1,
  _maxListeners: undefined,
  socket: <ref *1> Socket {
    connecting: false,
    _hadError: false,
    _parent: null,
    _host: null,
    _readableState: ReadableState {
      objectMode: false,
      highWaterMark: 16384,
      buffer: BufferList { head: null, tail: null, length: 0 },
      length: 0,
      pipes: [],
      flowing: true,
      ended: false,
      endEmitted: false,
      reading: true,
      sync: false,
      needReadable: true,
      emittedReadable: false,
      readableListening: false,
      resumeScheduled: false,
      errorEmitted: false,
      emitClose: false,
      autoDestroy: false,
      destroyed: false,
      errored: null,
      closed: false,
      closeEmitted: false,
      defaultEncoding: 'utf8',
      awaitDrainWriters: null,
      multiAwaitDrain: false,
      readingMore: false,
      dataEmitted: false,
      decoder: null,
      encoding: null,
      [Symbol(kPaused)]: false
    },
    _events: [Object: null prototype] {
      end: [Array],
      timeout: [Function: socketOnTimeout],
      data: [Function: bound socketOnData],
      error: [Function: socketOnError],
      close: [Array],
      drain: [Function: bound socketOnDrain],
      resume: [Function: onSocketResume],
      pause: [Function: onSocketPause]
    },
    _eventsCount: 8,
    _maxListeners: undefined,
    _writableState: WritableState {
      objectMode: false,
      highWaterMark: 16384,
      finalCalled: false,
      needDrain: false,
      ending: false,
      ended: false,
      finished: false,
      destroyed: false,
      decodeStrings: false,
      defaultEncoding: 'utf8',
      length: 0,
      writing: false,
      corked: 0,
      sync: true,
      bufferProcessing: false,
      onwrite: [Function: bound onwrite],
      writecb: null,
      writelen: 0,
      afterWriteTickInfo: null,
      buffered: [],
      bufferedIndex: 0,
      allBuffers: true,
      allNoop: true,
      pendingcb: 0,
      prefinished: false,
      errorEmitted: false,
      emitClose: false,
      autoDestroy: false,
      errored: null,
      closed: false,
      closeEmitted: false
    },
    allowHalfOpen: true,
    _sockname: null,
    _pendingData: null,
    _pendingEncoding: '',
    server: Server {
      maxHeaderSize: undefined,
      insecureHTTPParser: undefined,
      _events: [Object: null prototype],
      _eventsCount: 5,
      _maxListeners: undefined,
      _connections: 1,
      _handle: [TCP],
      _usingWorkers: false,
      _workers: [],
      _unref: false,
      allowHalfOpen: true,
      pauseOnConnect: false,
      httpAllowHalfOpen: false,
      timeout: 0,
      keepAliveTimeout: 5000,
      maxHeadersCount: null,
      headersTimeout: 60000,
      requestTimeout: 0,
      _connectionKey: '6::::8000',
      [Symbol(IncomingMessage)]: [Function: IncomingMessage],
      [Symbol(ServerResponse)]: [Function: ServerResponse],
      [Symbol(kCapture)]: false,
      [Symbol(async_id_symbol)]: 220
    },
    _server: Server {
      maxHeaderSize: undefined,
      insecureHTTPParser: undefined,
      _events: [Object: null prototype],
      _eventsCount: 5,
      _maxListeners: undefined,
      _connections: 1,
      _handle: [TCP],
      _usingWorkers: false,
      _workers: [],
      _unref: false,
      allowHalfOpen: true,
      pauseOnConnect: false,
      httpAllowHalfOpen: false,
      timeout: 0,
      keepAliveTimeout: 5000,
      maxHeadersCount: null,
      headersTimeout: 60000,
      requestTimeout: 0,
      _connectionKey: '6::::8000',
      [Symbol(IncomingMessage)]: [Function: IncomingMessage],
      [Symbol(ServerResponse)]: [Function: ServerResponse],
      [Symbol(kCapture)]: false,
      [Symbol(async_id_symbol)]: 220
    },
    parser: HTTPParser {
      '0': [Function: bound setRequestTimeout],
      '1': [Function: parserOnHeaders],
      '2': [Function: parserOnHeadersComplete],
      '3': [Function: parserOnBody],
      '4': [Function: parserOnMessageComplete],
      '5': [Function: bound onParserExecute],
      '6': [Function: bound onParserTimeout],
      _headers: [],
      _url: '',
      socket: [Circular *1],
      incoming: [Circular *2],
      outgoing: null,
      maxHeaderPairs: 2000,
      _consumed: true,
      onIncoming: [Function: bound parserOnIncoming],
      [Symbol(resource_symbol)]: [HTTPServerAsyncResource]
    },
    on: [Function: socketListenerWrap],
    addListener: [Function: socketListenerWrap],
    prependListener: [Function: socketListenerWrap],
    _paused: false,
    _httpMessage: ServerResponse {
      _events: [Object: null prototype],
      _eventsCount: 1,
      _maxListeners: undefined,
      outputData: [],
      outputSize: 0,
      writable: true,
      destroyed: false,
      _last: false,
      chunkedEncoding: false,
      shouldKeepAlive: false,
      _defaultKeepAlive: true,
      useChunkedEncodingByDefault: true,
      sendDate: true,
      _removedConnection: false,
      _removedContLen: false,
      _removedTE: false,
      _contentLength: null,
      _hasBody: true,
      _trailer: '',
      finished: false,
      _headerSent: false,
      socket: [Circular *1],
      _header: null,
      _keepAliveTimeout: 5000,
      _onPendingData: [Function: bound updateOutgoingData],
      _sent100: false,
      _expect_continue: false,
      [Symbol(kCapture)]: false,
      [Symbol(kNeedDrain)]: false,
      [Symbol(corked)]: 0,
      [Symbol(kOutHeaders)]: null
    },
    [Symbol(async_id_symbol)]: 5730,
    [Symbol(kHandle)]: TCP {
      reading: true,
      onconnection: null,
      _consumed: true,
      [Symbol(owner_symbol)]: [Circular *1]
    },
    [Symbol(kSetNoDelay)]: false,
    [Symbol(lastWriteQueueSize)]: 0,
    [Symbol(timeout)]: null,
    [Symbol(kBuffer)]: null,
    [Symbol(kBufferCb)]: null,
    [Symbol(kBufferGen)]: null,
    [Symbol(kCapture)]: false,
    [Symbol(kBytesRead)]: 0,
    [Symbol(kBytesWritten)]: 0,
    [Symbol(RequestTimeout)]: undefined
  },
  httpVersionMajor: 1,
  httpVersionMinor: 1,
  httpVersion: '1.1',
  complete: false,
  headers: {
    host: '<services.onlyoffice.hostname>',
    'x-forwarded-host': '<services.onlyoffice.hostname>',
    'x-forwarded-proto': 'https',
    'x-forwarded-for': 'MY_IP',
    connection: 'close',
    'user-agent': '...',
    accept: '*/*',
    'accept-language': 'en-US,en;q=0.5',
    'accept-encoding': 'gzip, deflate, br',
    referer: 'https://<services.onlyoffice.hostname>/7.3.0/web-apps/apps/documenteditor/main/index_loader.html?_dc=7.3.0-184&lang=en&customer=ONLYOFFICE&frameEditorId=iframeEditor&compact=true&parentOrigin=<REMOTE_HOSTNAME>&uitheme=theme-classic-light',
    dnt: '1',
    'sec-fetch-dest': 'empty',
    'sec-fetch-mode': 'cors',
    'sec-fetch-site': 'same-origin',
    'sec-gpc': '1'
  },
  rawHeaders: [...],
  trailers: {},
  rawTrailers: [],
  aborted: false,
  upgrade: false,
  url: '/doc/.../c/info?t=1676024546920',
  method: 'GET',
  statusCode: null,
  statusMessage: null,
  client: <ref *1> Socket {
    connecting: false,
    _hadError: false,
    _parent: null,
    _host: null,
    _readableState: ReadableState {
      objectMode: false,
      highWaterMark: 16384,
      buffer: BufferList { head: null, tail: null, length: 0 },
      length: 0,
      pipes: [],
      flowing: true,
      ended: false,
      endEmitted: false,
      reading: true,
      sync: false,
      needReadable: true,
      emittedReadable: false,
      readableListening: false,
      resumeScheduled: false,
      errorEmitted: false,
      emitClose: false,
      autoDestroy: false,
      destroyed: false,
      errored: null,
      closed: false,
      closeEmitted: false,
      defaultEncoding: 'utf8',
      awaitDrainWriters: null,
      multiAwaitDrain: false,
      readingMore: false,
      dataEmitted: false,
      decoder: null,
      encoding: null,
      [Symbol(kPaused)]: false
    },
    _events: [Object: null prototype] {
      end: [Array],
      timeout: [Function: socketOnTimeout],
      data: [Function: bound socketOnData],
      error: [Function: socketOnError],
      close: [Array],
      drain: [Function: bound socketOnDrain],
      resume: [Function: onSocketResume],
      pause: [Function: onSocketPause]
    },
```
